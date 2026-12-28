import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'widget_store.dart';

/// Service for native Kotlin operations via method channel.
/// Handles SVG generation, weather fetching, and cache management.
class NativeSvgService {
  static const _channel = MethodChannel('org.bortnik.meteogram/svg');

  // Cache keys (must match Kotlin WeatherFetcher constants)
  static const _keyLastWeatherUpdate = 'last_weather_update';
  static const _keyCachedCityName = 'cached_city_name';
  static const _keyCachedLocationSource = 'cached_location_source';
  static const _keyCurrentTempCelsius = 'current_temperature_celsius';

  /// Staleness threshold for weather data (15 minutes)
  static const _staleThreshold = Duration(minutes: 15);

  // ============ Weather Fetching ============

  /// Reason for the most recent failed [fetchWeather] — the native error
  /// message (e.g. `HTTP 429`, `UnknownHostException: ...`), or null after a
  /// success. Surfaced on the error screen for diagnostics.
  static String? lastFetchError;

  /// Fetch weather data via native Kotlin HTTP client.
  /// Weather is saved to SharedPreferences for later use.
  /// Returns true on success, false on failure ([lastFetchError] holds why).
  static Future<bool> fetchWeather({
    required double latitude,
    required double longitude,
  }) async {
    lastFetchError = null;
    try {
      final result = await _channel.invokeMethod<bool>('fetchWeather', {
        'latitude': latitude,
        'longitude': longitude,
      });
      return result ?? false;
    } on PlatformException catch (e) {
      lastFetchError = e.message;
      debugPrint('Native weather fetch failed: ${e.message}');
      return false;
    }
  }

  // ============ Reverse Geocoding ============

  /// Reverse-geocode coordinates to a city name via the native Android Geocoder.
  /// Returns null if no name is available or the lookup fails.
  static Future<String?> reverseGeocode({
    required double latitude,
    required double longitude,
  }) async {
    try {
      return await _channel.invokeMethod<String>('reverseGeocode', {
        'latitude': latitude,
        'longitude': longitude,
      });
    } on PlatformException catch (e) {
      debugPrint('Native reverse geocode failed: ${e.message}');
      return null;
    }
  }

  // ============ External Links ============

  /// Open [url] in the default browser via a native ACTION_VIEW intent.
  /// Returns true on success.
  static Future<bool> openUrl(String url) async {
    try {
      final result = await _channel.invokeMethod<bool>('openUrl', {'url': url});
      return result ?? false;
    } on PlatformException catch (e) {
      debugPrint('Native openUrl failed: ${e.message}');
      return false;
    }
  }

  // ============ Cache Reading ============

  /// Get current temperature in Celsius (saved by Kotlin when weather is fetched).
  static Future<double?> getCurrentTemperatureCelsius() async {
    // Native side stores this as a string; WidgetStore returns it verbatim
    final tempStr = await WidgetStore.getWidgetData<String>(_keyCurrentTempCelsius);
    if (tempStr == null) return null;
    return double.tryParse(tempStr);
  }

  /// Get timestamp of last weather update.
  static Future<DateTime?> getLastWeatherUpdate() async {
    // Native side stores this as a string; WidgetStore returns it verbatim
    final lastUpdateStr = await WidgetStore.getWidgetData<String>(_keyLastWeatherUpdate);
    if (lastUpdateStr == null) return null;
    final lastUpdate = int.tryParse(lastUpdateStr);
    if (lastUpdate == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(lastUpdate);
  }

  /// Whether there is a cached forecast that still covers the current hour.
  static Future<bool> hasWeatherData() async {
    return await _channel.invokeMethod<bool>('hasForecast') ?? false;
  }

  /// "Updated Sun 17:36" in the device language when the cached forecast is over a
  /// day old, otherwise null.
  static Future<String?> getOutdatedLabel() {
    return _channel.invokeMethod<String>('getOutdatedLabel');
  }

  /// Get cached city name.
  static Future<String?> getCachedCityName() async {
    return WidgetStore.getWidgetData<String>(_keyCachedCityName);
  }

  /// Get cached location source.
  static Future<String?> getCachedLocationSource() async {
    return WidgetStore.getWidgetData<String>(_keyCachedLocationSource);
  }

  /// Check if cached data is stale (older than 15 minutes).
  static Future<bool> isCacheStale() async {
    // Native side stores this as a string; WidgetStore returns it verbatim
    final lastUpdateStr = await WidgetStore.getWidgetData<String>(_keyLastWeatherUpdate);
    if (lastUpdateStr == null) return true;
    final lastUpdate = int.tryParse(lastUpdateStr);
    if (lastUpdate == null) return true;

    final age = DateTime.now().millisecondsSinceEpoch - lastUpdate;
    return age > _staleThreshold.inMilliseconds;
  }

  // ============ Cache Writing ============

  /// Save location info to cache for offline display.
  static Future<void> cacheLocationInfo(String? cityName, String? locationSource) async {
    if (cityName != null) {
      await WidgetStore.saveWidgetData<String>(_keyCachedCityName, cityName);
    }
    if (locationSource != null) {
      await WidgetStore.saveWidgetData<String>(_keyCachedLocationSource, locationSource);
    }
  }

  /// Chart rendering modes for the native generator.
  /// Matches the string values expected by MainActivity.generateSvgFromCache.
  static const chartModeHourly = 'hourly';
  static const chartModeWeekly = 'weekly';

  /// Generate SVG string using native Kotlin generator.
  /// Returns null if generation fails (e.g., no cached weather data).
  ///
  /// The native generator reads weather data from SharedPreferences,
  /// so weather must be cached before calling this.
  ///
  /// [mode] selects which chart to render: 'hourly' (default, 48h) or 'weekly' (7 days).
  static Future<String?> generateSvg({
    required int width,
    required int height,
    required bool isLight,
    required bool usesFahrenheit,
    String mode = chartModeHourly,
  }) async {
    try {
      final result = await _channel.invokeMethod<String>('generateSvg', {
        'width': width,
        'height': height,
        'isLight': isLight,
        'usesFahrenheit': usesFahrenheit,
        'mode': mode,
      });
      return result;
    } on PlatformException catch (e) {
      debugPrint('Native SVG generation failed: ${e.message}');
      return null;
    }
  }

  /// Rasterize an SVG string to PNG bytes natively (AndroidSVG → Bitmap → PNG).
  ///
  /// The in-app chart is displayed with a plain Flutter [Image] over these
  /// bytes rather than a native PlatformView. This keeps the meteogram out of
  /// Impeller's external-texture path, whose `Image.getHardwareBuffer()` JNI
  /// call fatally aborts on some Vulkan devices (e.g. Adreno / Android 12 —
  /// flutter/flutter#175267). Rasterization is identical to the home-screen
  /// widget's (same AndroidSVG renderer in `MainActivity.renderSvgToPng`).
  ///
  /// Returns null if rasterization fails.
  static Future<Uint8List?> renderSvgToPng({
    required String svg,
    required int width,
    required int height,
  }) async {
    try {
      return await _channel.invokeMethod<Uint8List>('renderSvg', {
        'svg': svg,
        'width': width,
        'height': height,
      });
    } on PlatformException catch (e) {
      debugPrint('Native SVG rasterization failed: ${e.message}');
      return null;
    }
  }

  /// Generate both light and dark SVG strings.
  /// Returns a record with light and dark SVGs, or nulls if generation fails.
  static Future<({String? light, String? dark})> generateSvgPair({
    required int width,
    required int height,
    required bool usesFahrenheit,
    String mode = chartModeHourly,
  }) async {
    final light = await generateSvg(
      width: width,
      height: height,
      isLight: true,
      usesFahrenheit: usesFahrenheit,
      mode: mode,
    );
    final dark = await generateSvg(
      width: width,
      height: height,
      isLight: false,
      usesFahrenheit: usesFahrenheit,
      mode: mode,
    );
    return (light: light, dark: dark);
  }
}
