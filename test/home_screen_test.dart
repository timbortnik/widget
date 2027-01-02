import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meteogram_widget/a11y_ids.dart';
import 'package:meteogram_widget/l10n/app_localizations.dart';
import 'package:meteogram_widget/screens/home_screen.dart';
import 'package:meteogram_widget/services/material_you_service.dart';
import 'package:meteogram_widget/services/scheme_service.dart';
import 'package:meteogram_widget/theme/app_theme.dart';

/// A 1x1 transparent PNG — what the native `renderSvg` rasterizer returns,
/// minimal but valid so `Image.memory` decodes it without error.
final kTransparentPixelPng = Uint8List.fromList(<int>[
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D,
  0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
  0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
  0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

/// An [HttpClient] without a network: every request fails.
class _OfflineHttpClient extends Fake implements HttpClient {
  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) async =>
      throw const SocketException('offline');

  @override
  void close({bool force = false}) {}
}

/// Widget tests for HomeScreen.
///
/// These tests verify UI rendering for different states:
/// - Loading state
/// - Error state
/// - Success state with weather data
///
/// Note: HomeScreen has a periodic timer for auto-refresh, so we use
/// pump() with specific durations instead of pumpAndSettle() to avoid timeouts.
void main() {
  test('charts go side by side on landscape and square screens', () {
    for (final (name, size, expected) in const [
      ('phone', Size(411, 891), false),
      ('phone, landscape', Size(891, 411), true),
      ('foldable, 1:1', Size(802, 802), true),
      ('foldable, slightly tall', Size(791, 820), true),
      ('foldable, 4:3 landscape', Size(1024, 768), true),
      ('foldable, 4:3 portrait', Size(768, 1024), false),
      ('tablet, portrait', Size(800, 1280), false),
      ('phone, square split screen', Size(411, 440), false),
    ]) {
      expect(chartsSideBySide(size), expected, reason: name);
    }
  });

  TestWidgetsFlutterBinding.ensureInitialized();

  // Mock data for tests - use current timestamp to avoid staleness refresh loops
  const mockTemperature = '20.5';
  late String mockTimestamp;
  const mockCityName = 'Berlin';
  const mockLocationSource = 'gps';

  /// Storage for HomeWidget mock data
  Map<String, dynamic> homeWidgetData = {};

  /// Native location state the tests can drive, and the settings screens opened.
  var mockServiceEnabled = true;
  var mockPermission = 'granted';
  Map<String, double>? mockPosition;
  final openedSettings = <String>[];

  /// Native battery check: battery usage "Restricted" with a widget placed.
  var mockBackgroundRestricted = false;

  /// Why loading a forecast fails, if it does, and the city of each attempt.
  String? mockFetchError;
  final fetchedCities = <String?>[];

  /// What native says about an outdated forecast.
  String? mockOutdatedLabel;

  /// Native widget placement, whether the launcher takes an "add widget"
  /// request, and the `weekly` argument of each request made.
  var mockPlacement = 'placed';
  var mockPinAccepted = true;
  final pinRequests = <bool>[];
  var goHomeCalls = 0;

  /// Setup mock method channels before each test
  setUp(() {
    // Use current timestamp to avoid triggering staleness refresh
    mockTimestamp = DateTime.now().millisecondsSinceEpoch.toString();
    mockServiceEnabled = true;
    mockPermission = 'granted';
    mockPosition = {'latitude': 52.52, 'longitude': 13.405};
    openedSettings.clear();
    mockBackgroundRestricted = false;
    mockOutdatedLabel = null;
    mockFetchError = null;
    fetchedCities.clear();
    mockPlacement = 'placed';
    mockPinAccepted = true;
    pinRequests.clear();
    goHomeCalls = 0;
    homeWidgetData = {};

    // Mock the native method channel: SVG generation, weather fetch, and the
    // widget-store KV API that WidgetStore drives — all on one channel.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('org.bortnik.meteogram/svg'),
      (MethodCall methodCall) async {
        switch (methodCall.method) {
          case 'saveWidgetData':
            final args = methodCall.arguments as Map;
            final id = args['id'] as String?;
            if (id != null) {
              homeWidgetData[id] = args['data'];
            }
            return true;
          case 'getWidgetData':
            final args = methodCall.arguments as Map;
            return homeWidgetData[args['id'] as String?];
          case 'hasForecast':
            return homeWidgetData.containsKey('last_weather_update');
          case 'getOutdatedLabel':
            return mockOutdatedLabel;
          case 'updateWidget':
            return true;
          case 'fetchWeather':
            final args = methodCall.arguments as Map;
            fetchedCities.add(args['city'] as String?);
            if (mockFetchError != null) {
              throw PlatformException(code: 'FETCH_FAILED', message: mockFetchError);
            }
            // Simulate successful fetch - populate mock data with current time
            homeWidgetData['cached_city_name'] = args['city'];
            homeWidgetData['cached_location_source'] = args['source'];
            homeWidgetData['last_weather_update'] =
                DateTime.now().millisecondsSinceEpoch.toString();
            homeWidgetData['current_temperature_celsius'] = mockTemperature;
            return true;
          case 'generateSvg':
            // Return minimal valid SVG
            return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 50"></svg>';
          case 'renderSvg':
            // Native rasterizer returns PNG bytes; a 1x1 transparent PNG is
            // enough for Image.memory to decode without error.
            return kTransparentPixelPng;
          case 'reverseGeocode':
            // Native Geocoder lookup (coords -> city name)
            return mockCityName;
          // LocationBridge methods (native LocationManager)
          case 'isLocationServiceEnabled':
            return mockServiceEnabled;
          case 'checkLocationPermission':
            return mockPermission;
          case 'requestLocationPermission':
            return mockPermission;
          case 'getCurrentPosition':
            // Finding no fix takes a while, long enough to show the spinner.
            if (mockPosition == null) {
              await Future<void>.delayed(const Duration(milliseconds: 500));
            }
            return mockPosition;
          case 'getLastKnownPosition':
            return mockPosition;
          case 'openLocationSettings':
          case 'openAppSettings':
            openedSettings.add(methodCall.method);
            return true;
          case 'isWidgetBackgroundRestricted':
            return mockBackgroundRestricted;
          case 'getWidgetPlacement':
            return mockPlacement;
          case 'requestPinWidget':
            pinRequests.add((methodCall.arguments as Map)['weekly'] as bool);
            return mockPinAccepted;
          case 'goHome':
            goHomeCalls++;
            return null;
          default:
            return null;
        }
      },
    );
  });

  tearDown(() {
    // Clean up mock handlers
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('org.bortnik.meteogram/svg'), null);
  });

  /// Helper to wrap HomeScreen with required providers
  Widget createTestApp({MaterialYouColors? materialYouColors, Locale locale = const Locale('en')}) {
    return MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale,
      theme: AppTheme.light(null),
      darkTheme: AppTheme.dark(null),
      home: HomeScreen(materialYouColors: materialYouColors),
    );
  }

  group('HomeScreen loading state', () {
    testWidgets('shows loading indicator initially', (tester) async {
      await tester.pumpWidget(createTestApp());

      // Should show loading indicator on first frame
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows loading text initially', (tester) async {
      await tester.pumpWidget(createTestApp());

      // Should show loading message (from app_en.arb)
      expect(find.text('Loading weather...'), findsOneWidget);
    });
  });

  group('HomeScreen success state', () {
    testWidgets('displays temperature after loading', (tester) async {
      // Pre-populate cache to skip loading
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;

      await tester.pumpWidget(createTestApp());
      // Use pump with duration instead of pumpAndSettle to avoid timer issues
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // Should show temperature (69°F in US locale, or 21°C elsewhere)
      // Look for the value somewhere on screen
      final tempFinder = find.byWidgetPredicate(
        (widget) => widget is Text && widget.data != null && widget.data!.contains('69'),
      );
      expect(tempFinder, findsWidgets);
    });

    testWidgets('tells when an outdated forecast was updated', (tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      mockOutdatedLabel = 'Updated Sun 17:36';

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Updated Sun 17:36'), findsOneWidget);
    });

    testWidgets('renders both charts as images, not the placeholder', (tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // The Semantics(identifier:) + Image only exist once the native PNG is
      // cached; the fallback path is a bare SizedBox with neither. Asserting
      // the identifiers proves the real chart path was taken for both modes.
      Finder chartById(String id) => find.byWidgetPredicate(
            (widget) => widget is Semantics && widget.properties.identifier == id,
          );
      expect(chartById(A11yIds.homeHourlyChart), findsOneWidget);
      expect(chartById(A11yIds.homeWeeklyChart), findsOneWidget);
      // Each chart is a real Flutter Image over the rasterized bytes.
      expect(find.byType(Image), findsNWidgets(2));
    });

    testWidgets('displays location name after loading', (tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // Should show city name
      expect(find.textContaining(mockCityName), findsOneWidget);
    });

    testWidgets('has RefreshIndicator for pull-to-refresh', (tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // Should have RefreshIndicator
      expect(find.byType(RefreshIndicator), findsOneWidget);
    });

    testWidgets('shows legend items', (tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // Should show legend items
      expect(find.text('Daylight'), findsOneWidget);
      expect(find.text('Precipitation'), findsOneWidget);
    });

    testWidgets('shows Open-Meteo attribution', (tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // Should show Open-Meteo attribution
      expect(find.textContaining('Open-Meteo'), findsOneWidget);
    });

    testWidgets('shows GPS indicator for GPS location', (tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = 'gps';

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // Should show GPS indicator
      expect(find.byIcon(Icons.gps_fixed), findsOneWidget);
    });
  });

  group('HomeScreen location picker', () {
    testWidgets('location row opens bottom sheet when tapped', (tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // Tap the location row
      await tester.tap(find.textContaining(mockCityName));
      await tester.pump(const Duration(milliseconds: 500));

      // Should open bottom sheet with location picker
      expect(find.text('Select Location'), findsOneWidget);
    });

    testWidgets('location picker shows current-location option', (tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // The chip names the source "Current location", not "GPS".
      expect(find.text('$mockCityName · Current location'), findsOneWidget);

      // Open location picker
      await tester.tap(find.textContaining(mockCityName));
      await tester.pump(const Duration(milliseconds: 500));

      // Should show the current-location option
      expect(find.text('Current location'), findsOneWidget);
      expect(find.text('Device location'), findsOneWidget);
      expect(find.textContaining('GPS'), findsNothing);
    });

    /// Opens the picker and taps the current-location option.
    Future<void> tapCurrentLocationOption(WidgetTester tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;
      homeWidgetData['last_gps_latitude'] = 52.52;
      homeWidgetData['last_gps_longitude'] = 13.405;
      homeWidgetData['last_gps_city'] = mockCityName;

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      await tester.tap(find.textContaining(mockCityName));
      // First pump starts the sheet's entrance animation, second finishes it;
      // until then the sheet sits below the screen and taps miss.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(find.text('Current location'));
      // Let the SnackBar finish sliding in: its action isn't hittable before,
      // and its auto-dismiss timer only starts once the entrance completes.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
    }

    testWidgets('location off: says so, Settings opens location settings', (tester) async {
      mockServiceEnabled = false;
      await tapCurrentLocationOption(tester);

      expect(find.text('Location is off. Enable in device settings.'), findsOneWidget);
      await tester.tap(find.widgetWithText(SnackBarAction, 'Settings'));
      await tester.pump();
      expect(openedSettings, ['openLocationSettings']);
    });

    testWidgets('permission denied: says so, Settings opens app settings', (tester) async {
      mockPermission = 'denied';
      await tapCurrentLocationOption(tester);

      expect(find.text('Location permission denied. Enable in app settings.'), findsOneWidget);
      await tester.tap(find.widgetWithText(SnackBarAction, 'Settings'));
      await tester.pump();
      expect(openedSettings, ['openAppSettings']);
    });

    testWidgets('location message auto-dismisses despite its action', (tester) async {
      mockServiceEnabled = false;
      await tapCurrentLocationOption(tester);
      expect(find.text('Location is off. Enable in device settings.'), findsOneWidget);

      // Flutter >= 3.38 would keep a SnackBar with an action up forever
      // (flutter/flutter#173084) unless persist is false.
      await tester.pump(const Duration(seconds: 5));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Location is off. Enable in device settings.'), findsNothing);
    });

    testWidgets('location message stays up for screen-reader users', (tester) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(accessibleNavigation: true);
      addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
      mockServiceEnabled = false;
      await tapCurrentLocationOption(tester);

      await tester.pump(const Duration(seconds: 5));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Location is off. Enable in device settings.'), findsOneWidget);
    });

    testWidgets('location picker labels are localized', (tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;
      // A recent city, so the "Recent" header is shown.
      homeWidgetData['recent_cities'] =
          '[{"name":"Lviv","country":"Ukraine","latitude":49.84,"longitude":24.03}]';

      await tester.pumpWidget(createTestApp(locale: const Locale('uk')));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      await tester.tap(find.textContaining(mockCityName));
      await tester.pump(const Duration(milliseconds: 500));
      // Recent cities load asynchronously once the sheet opens.
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('Поточне місце'), findsOneWidget);
      expect(find.text('Місцезнаходження пристрою'), findsOneWidget);
      expect(find.text('Нещодавні'), findsOneWidget);
      expect(find.text('Device location'), findsNothing);
      expect(find.text('Recent'), findsNothing);
    });

    testWidgets('location picker has search field', (tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // Open location picker
      await tester.tap(find.textContaining(mockCityName));
      await tester.pump(const Duration(milliseconds: 500));

      // Should have search field
      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Search city...'), findsOneWidget);
    });
  });

  group('HomeScreen sheets and system bars', () {
    const statusBar = 40.0;
    const navigationBar = 48.0;

    Finder byA11yId(String id) => find.byWidgetPredicate(
          (widget) => widget is Semantics && widget.properties.identifier == id,
        );

    /// Opens the sheet behind [buttonId] on a [size] screen drawn edge-to-edge.
    Future<void> openSheet(WidgetTester tester, Size size, String buttonId) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      tester.view.padding =
          const FakeViewPadding(top: statusBar, bottom: navigationBar);
      tester.view.viewPadding =
          const FakeViewPadding(top: statusBar, bottom: navigationBar);
      addTearDown(tester.view.reset);

      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;
      homeWidgetData['recent_cities'] = jsonEncode([
        for (var i = 0; i < 5; i++)
          {'name': 'City $i', 'country': 'X', 'latitude': i, 'longitude': i},
      ]);

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(byA11yId(buttonId));
      await tester.pumpAndSettle();
    }

    /// Expands the location picker and scrolls its list to the end.
    Future<void> scrollToEnd(WidgetTester tester) async {
      final list = find.descendant(
        of: find.byType(DraggableScrollableSheet),
        matching: find.byType(ListView),
      );
      for (var i = 0; i < 3; i++) {
        await tester.drag(list, const Offset(0, -400));
        await tester.pumpAndSettle();
      }
    }

    testWidgets('location picker title stays below the status bar', (tester) async {
      await openSheet(tester, const Size(600, 800), A11yIds.homeLocationSelector);
      await scrollToEnd(tester);

      expect(tester.getTopLeft(find.byType(DraggableScrollableSheet)).dy,
          greaterThanOrEqualTo(statusBar));
      expect(tester.getTopLeft(find.text('Select Location')).dy,
          greaterThanOrEqualTo(statusBar));
    });

    testWidgets('last city scrolls clear of the navigation bar', (tester) async {
      await openSheet(tester, const Size(600, 500), A11yIds.homeLocationSelector);
      await scrollToEnd(tester);

      expect(tester.getBottomLeft(find.widgetWithText(ListTile, 'City 4')).dy,
          lessThanOrEqualTo(500 - navigationBar));
    });

    testWidgets('last city scrolls clear of the keyboard', (tester) async {
      const keyboard = 300.0;
      await openSheet(tester, const Size(600, 800), A11yIds.homeLocationSelector);
      // Android reports the navigation bar as covered while the keyboard is up.
      tester.view.viewInsets = const FakeViewPadding(bottom: keyboard);
      tester.view.padding = const FakeViewPadding(top: statusBar);
      await tester.pumpAndSettle();
      await scrollToEnd(tester);

      expect(tester.getBottomLeft(find.widgetWithText(ListTile, 'City 4')).dy,
          lessThanOrEqualTo(800 - keyboard));
    });

    testWidgets('theme picker stays below the status bar on a short screen',
        (tester) async {
      await openSheet(tester, const Size(800, 400), A11yIds.homeThemeButton);

      expect(tester.getTopLeft(find.text('Theme')).dy,
          greaterThanOrEqualTo(statusBar));
      expect(tester.getTopLeft(find.byType(BottomSheet)).dy,
          greaterThanOrEqualTo(statusBar));
    });
  });

  group('HomeScreen add-widget card', () {
    const prompt = 'Add the forecast to your home screen';
    final manual = find.textContaining('Touch and hold');

    Future<void> pumpHome(WidgetTester tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
    }

    testWidgets('is absent while a widget is placed', (tester) async {
      await pumpHome(tester);
      expect(find.text(prompt), findsNothing);
    });

    testWidgets('each button asks the launcher for its widget', (tester) async {
      mockPlacement = 'canPin';
      await pumpHome(tester);
      expect(find.text(prompt), findsOneWidget);
      expect(manual, findsNothing);

      await tester.tap(find.text('48 hours'));
      await tester.tap(find.text('7 days'));
      await tester.pump();
      expect(pinRequests, [false, true]);
      // Requested isn't accepted: the offer stays until a widget is placed.
      expect(find.text(prompt), findsOneWidget);
    });

    for (final (name, size, oneRow) in const [
      ('landscape puts the buttons beside the prompt', Size(1000, 500), true),
      ('portrait puts the buttons below the prompt', Size(600, 1000), false),
    ]) {
      testWidgets(name, (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        addTearDown(tester.view.reset);
        mockPlacement = 'canPin';
        await pumpHome(tester);

        final promptBox = tester.getRect(find.text(prompt));
        final buttonBox = tester.getRect(find.widgetWithText(OutlinedButton, '48 hours'));
        expect(buttonBox.left >= promptBox.right, oneRow);
        expect(buttonBox.top >= promptBox.bottom, !oneRow);
      });
    }

    testWidgets('goes away on return once a widget is placed', (tester) async {
      mockPlacement = 'canPin';
      await pumpHome(tester);

      mockPlacement = 'placed';
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text(prompt), findsNothing);
      await tester.pump(const Duration(seconds: 1));
      expect(goHomeCalls, 0, reason: 'the widget was not added through the card');
    });

    /// Taps "48 hours", then passes through [states] as the dialog closes with
    /// the widget [placed] or not.
    Future<void> addThroughDialog(
      WidgetTester tester,
      List<AppLifecycleState> states, {
      required bool placed,
    }) async {
      mockPlacement = 'canPin';
      await pumpHome(tester);
      await tester.tap(find.text('48 hours'));
      await tester.pump();

      if (placed) mockPlacement = 'placed';
      states.forEach(tester.binding.handleAppLifecycleStateChanged);
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
    }

    const dialogClosed = [AppLifecycleState.inactive, AppLifecycleState.resumed];

    testWidgets('accepting the dialog leads to the home screen', (tester) async {
      await addThroughDialog(tester, dialogClosed, placed: true);
      expect(find.text(prompt), findsNothing);
      expect(goHomeCalls, 1);
    });

    testWidgets('cancelling the dialog stays in the app', (tester) async {
      await addThroughDialog(tester, dialogClosed, placed: false);
      expect(find.text(prompt), findsOneWidget);
      expect(goHomeCalls, 0);

      // A widget added some other way later doesn't count as this dialog's.
      mockPlacement = 'placed';
      dialogClosed.forEach(tester.binding.handleAppLifecycleStateChanged);
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(goHomeCalls, 0);
    });

    testWidgets('coming back after placing it by hand stays in the app', (tester) async {
      await addThroughDialog(
        tester,
        const [
          AppLifecycleState.inactive,
          AppLifecycleState.hidden,
          AppLifecycleState.paused,
          AppLifecycleState.hidden,
          AppLifecycleState.inactive,
          AppLifecycleState.resumed,
        ],
        placed: true,
      );
      expect(find.text(prompt), findsNothing);
      expect(goHomeCalls, 0);
    });

    testWidgets('explains the manual way when the launcher cannot add it', (tester) async {
      mockPlacement = 'manual';
      await pumpHome(tester);
      expect(manual, findsOneWidget);
      expect(find.text('48 hours'), findsNothing);
    });

    testWidgets('explains the manual way when the request is turned down', (tester) async {
      mockPlacement = 'canPin';
      mockPinAccepted = false;
      await pumpHome(tester);

      await tester.tap(find.text('48 hours'));
      await tester.pump();
      await tester.pump();
      expect(manual, findsOneWidget);
      expect(find.text('48 hours'), findsNothing);
    });
  });

  group('HomeScreen background restriction notice', () {
    const notice =
        "The widget can't update in the background. Allow background usage in app settings.";

    Future<void> pumpWithCachedData(WidgetTester tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;

      await tester.pumpWidget(createTestApp());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
    }

    testWidgets('no notice while background usage is allowed', (tester) async {
      await pumpWithCachedData(tester);

      expect(find.text(notice), findsNothing);
    });

    testWidgets('restricted: notice shows, Settings opens app settings', (tester) async {
      mockBackgroundRestricted = true;
      await pumpWithCachedData(tester);

      expect(find.text(notice), findsOneWidget);
      await tester.tap(find.widgetWithText(TextButton, 'Settings'));
      await tester.pump();
      expect(openedSettings, ['openAppSettings']);
    });

    testWidgets('notice goes away on return once the restriction is lifted', (tester) async {
      mockBackgroundRestricted = true;
      await pumpWithCachedData(tester);
      expect(find.text(notice), findsOneWidget);

      // The user allows background usage in system settings and comes back.
      mockBackgroundRestricted = false;
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text(notice), findsNothing);
    });
  });

  group('HomeScreen without a location', () {
    const title = 'Choose your city';
    const addWidget = 'Add the forecast to your home screen';

    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 300));
      }
    }

    Future<void> firstStart(WidgetTester tester) async {
      mockPermission = 'denied';
      mockPlacement = 'canPin';
      await tester.pumpWidget(createTestApp());
      await settle(tester);
    }

    testWidgets('asks for a city, saying why, without weather or widget offer', (tester) async {
      await firstStart(tester);

      expect(find.text(title), findsOneWidget);
      expect(find.text("Your location isn't available"), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Use my location'), findsOneWidget);
      // Neither offered nor marked as the current choice.
      expect(find.text('Current location'), findsNothing);
      expect(find.byIcon(Icons.check), findsNothing);
      expect(find.byType(BottomSheet), findsNothing);
      expect(find.text(addWidget), findsNothing);
      expect(homeWidgetData, isNot(contains('last_weather_update')));
    });

    testWidgets('choosing a city shows its forecast and the widget offer', (tester) async {
      homeWidgetData['recent_cities'] = jsonEncode([
        {'name': 'Kyiv', 'country': 'Ukraine', 'latitude': 50.45, 'longitude': 30.52},
      ]);
      await firstStart(tester);
      await tester.tap(find.text('Kyiv'));
      await settle(tester);

      expect(find.text(title), findsNothing);
      expect(find.text('Kyiv · Manual'), findsOneWidget);
      expect(find.text(addWidget), findsOneWidget);
    });

    testWidgets('a failed search says so and keeps the page', (tester) async {
      await HttpOverrides.runZoned(() async {
        await firstStart(tester);
        await tester.enterText(find.byType(TextField), 'Kyiv');
        await settle(tester);
      }, createHttpClient: (_) => _OfflineHttpClient());

      expect(find.text('Unable to search - check your connection'), findsOneWidget);
      expect(find.text('No cities found'), findsNothing);
      expect(find.text(title), findsOneWidget);
    });

    testWidgets('a search without matches says so in the app language', (tester) async {
      mockPermission = 'denied';
      await tester.pumpWidget(createTestApp(locale: const Locale('de')));
      await settle(tester);
      // Tests get an HTTP error for every request, which reads as no matches.
      await tester.enterText(find.byType(TextField), 'Xyzzy');
      await settle(tester);

      expect(find.text('Keine Städte gefunden'), findsOneWidget);
    });

    testWidgets('using my location while denied says so and keeps the page', (tester) async {
      await firstStart(tester);
      await tester.tap(find.text('Use my location'));
      await settle(tester);

      expect(find.text('Location permission denied. Enable in app settings.'), findsOneWidget);
      expect(find.text(title), findsOneWidget);
    });

    testWidgets('using my location once allowed shows the forecast', (tester) async {
      await firstStart(tester);
      mockPermission = 'granted';
      await tester.tap(find.text('Use my location'));
      await settle(tester);

      expect(find.text('$mockCityName · Current location'), findsOneWidget);
    });

    testWidgets('coming back with location allowed shows the forecast', (tester) async {
      await firstStart(tester);

      Future<void> comeBack() async {
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
        await settle(tester);
      }

      await comeBack();
      expect(find.text(title), findsOneWidget, reason: 'still denied');

      mockPermission = 'granted';
      await comeBack();
      expect(find.text(title), findsNothing);
      expect(find.text('$mockCityName · Current location'), findsOneWidget);
    });

    testWidgets('regaining focus keeps the search when location is allowed but not found',
        (tester) async {
      mockPosition = null;
      await tester.pumpWidget(createTestApp());
      await settle(tester);
      expect(find.text(title), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'Ky');

      // E.g. the keyboard opening for the first time, or the notification shade.
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await settle(tester);

      expect(find.text('Ky'), findsOneWidget);
    });

    testWidgets("an old default city's cached forecast doesn't hide the question",
        (tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = 'Berlin';
      homeWidgetData['cached_location_source'] = 'manual';
      await firstStart(tester);
      expect(find.text(title), findsOneWidget);
      expect(find.textContaining('Berlin'), findsNothing);
    });
  });

  group('HomeScreen city change', () {
    Future<void> settle(WidgetTester tester) async {
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    testWidgets('a failed change keeps the old city and tries again by itself',
        (tester) async {
      homeWidgetData['recent_cities'] = jsonEncode([
        {'name': 'Lviv', 'latitude': 49.84, 'longitude': 24.03, 'country': 'Ukraine'},
      ]);
      await tester.pumpWidget(createTestApp());
      await settle(tester);
      expect(find.textContaining('Berlin'), findsOneWidget);

      mockFetchError = 'HTTP 503';
      await tester.tap(find.textContaining('Berlin'));
      await settle(tester);
      await tester.tap(find.textContaining('Lviv'));
      await settle(tester);
      expect(fetchedCities.last, 'Lviv');
      expect(find.textContaining('Berlin'), findsOneWidget);

      mockFetchError = null;
      await tester.pump(const Duration(minutes: 1));
      await settle(tester);
      expect(find.textContaining('Lviv'), findsOneWidget);
      expect(find.textContaining('Berlin'), findsNothing);
    });
  });

  group('HomeScreen error state', () {
    testWidgets('shows error UI when no cached data and fetch fails',
        (tester) async {
      // Override to simulate fetch failure for a saved city.
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
        const MethodChannel('org.bortnik.meteogram/svg'),
        (MethodCall methodCall) async {
          if (methodCall.method == 'fetchWeather') {
            return false; // Simulate failure
          }
          if (methodCall.method == 'getWidgetData') {
            return const {
              'use_gps': false,
              'saved_latitude': 50.45,
              'saved_longitude': 30.52,
            }[(methodCall.arguments as Map)['id']];
          }
          return null;
        },
      );

      await tester.pumpWidget(createTestApp());
      // Wait for the error state to appear
      for (int i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      // Should show error state with retry button
      expect(find.text('Unable to load weather'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
      expect(find.byIcon(Icons.cloud_off_rounded), findsOneWidget);
    });

    Future<void> start(WidgetTester tester, {Locale locale = const Locale('en')}) async {
      await tester.pumpWidget(createTestApp(locale: locale));
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    testWidgets('says there is no connection, and loads once there is one', (tester) async {
      mockFetchError = 'NO_CONNECTION';
      await start(tester, locale: const Locale('de'));
      expect(find.text('Keine Internetverbindung'), findsOneWidget);
      expect(find.textContaining('NO_CONNECTION'), findsNothing);

      await tester.pump(const Duration(seconds: 5)); // Still offline
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Keine Internetverbindung'), findsOneWidget);

      mockFetchError = null;
      await tester.pump(const Duration(seconds: 5));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Keine Internetverbindung'), findsNothing);
      expect(find.textContaining('Berlin'), findsOneWidget);
    });

    testWidgets('shows a server error code but no other technical message', (tester) async {
      mockFetchError = 'HTTP 503';
      await start(tester);
      expect(find.text('HTTP 503'), findsOneWidget);

      mockFetchError = 'SSLException: handshake failed';
      await tester.pump(const Duration(minutes: 1));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Unable to load weather'), findsOneWidget);
      expect(find.textContaining('SSLException'), findsNothing);
      expect(find.text('HTTP 503'), findsNothing);
    });
  });

  group('HomeScreen dark mode', () {
    testWidgets('renders correctly in dark mode', (tester) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          theme: AppTheme.light(null),
          darkTheme: AppTheme.dark(null),
          themeMode: ThemeMode.dark,
          home: const HomeScreen(),
        ),
      );
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // Should render without errors in dark mode
      expect(find.byType(Scaffold), findsOneWidget);
      // Temperature should still be visible
      expect(find.textContaining('69'), findsWidgets);
    });
  });

  group('HomeScreen colour scheme picker', () {
    Finder byA11yId(String id) => find.byWidgetPredicate(
          (widget) => widget is Semantics && widget.properties.identifier == id,
        );

    Widget appWith({
      ChartScheme scheme = ChartScheme.materialYou,
      ValueChanged<ChartScheme>? onChanged,
      ThemeMode themeMode = ThemeMode.system,
    }) {
      return MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        theme: AppTheme.light(null),
        darkTheme: AppTheme.dark(null),
        themeMode: themeMode,
        home: HomeScreen(colorScheme: scheme, onColorSchemeChanged: onChanged),
      );
    }

    Future<void> openPicker(WidgetTester tester) async {
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(byA11yId(A11yIds.homeThemeButton));
      await tester.pumpAndSettle();
    }

    testWidgets('picker offers both theme and colour scheme sections',
        (tester) async {
      await tester.pumpWidget(appWith());
      await openPicker(tester);

      expect(find.text('Theme'), findsOneWidget);
      expect(find.text('Color scheme'), findsOneWidget);
      for (final id in [
        A11yIds.themeOptionSystem,
        A11yIds.themeOptionLight,
        A11yIds.themeOptionDark,
        A11yIds.schemeOptionDefault,
        A11yIds.schemeOptionThermal,
        A11yIds.schemeOptionHighContrast,
      ]) {
        expect(byA11yId(id), findsOneWidget, reason: '$id should be offered');
      }
    });

    /// Fill of the weather card — the one decorated container with a shadow.
    Color? cardColor(WidgetTester tester) {
      final card = tester.widgetList<Container>(find.byType(Container)).where((c) {
        final d = c.decoration;
        return d is BoxDecoration && d.boxShadow != null;
      }).single;
      return (card.decoration! as BoxDecoration).color;
    }

    Future<void> pumpWithWeather(
      WidgetTester tester,
      ChartScheme scheme, {
      ThemeMode themeMode = ThemeMode.system,
    }) async {
      homeWidgetData['last_weather_update'] = mockTimestamp;
      homeWidgetData['current_temperature_celsius'] = mockTemperature;
      homeWidgetData['cached_city_name'] = mockCityName;
      homeWidgetData['cached_location_source'] = mockLocationSource;
      await tester.pumpWidget(appWith(scheme: scheme, themeMode: themeMode));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
    }

    testWidgets('thermal dark card ground follows the current temperature', (tester) async {
      await pumpWithWeather(tester, ChartScheme.thermal, themeMode: ThemeMode.dark);

      expect(cardColor(tester),
          ChartScheme.thermal.groundColor(double.parse(mockTemperature), isDark: true));
    });

    testWidgets('high contrast paints the card behind the chart white',
        (tester) async {
      await pumpWithWeather(tester, ChartScheme.highContrast);

      expect(cardColor(tester), const Color(0xFFFFFFFF));
    });

    testWidgets('thermal light card ground follows the current temperature', (tester) async {
      await pumpWithWeather(tester, ChartScheme.thermal);

      expect(cardColor(tester),
          ChartScheme.thermal.groundColor(double.parse(mockTemperature), isDark: false));
      // A mild reading sits at the neutral middle, not at either tinted end.
      expect(cardColor(tester), isNot(const Color(0xFFFAF3F5)));
      expect(cardColor(tester), isNot(const Color(0xFFF0F6FA)));
    });

    testWidgets('thermal tints the current reading by its value', (tester) async {
      await pumpWithWeather(tester, ChartScheme.thermal);

      final reading = tester.widget<Text>(find.byWidgetPredicate(
        (widget) => widget is Text && widget.style?.fontSize == 64,
      ));
      expect(reading.style!.color,
          ChartScheme.thermal.temperatureColor(double.parse(mockTemperature), isDark: false));
    });

    testWidgets('thermal legend sun follows the current reading', (tester) async {
      await pumpWithWeather(tester, ChartScheme.thermal);

      final sun = tester.widget<Icon>(find.byIcon(Icons.wb_sunny_outlined));
      expect(sun.color,
          ChartScheme.thermal.daylightColor(double.parse(mockTemperature), isDark: false));
    });

    testWidgets('thermal legend shows snow beside rain', (tester) async {
      await pumpWithWeather(tester, ChartScheme.thermal);

      expect(find.byIcon(Icons.ac_unit), findsOneWidget);
      expect(find.byIcon(Icons.water_drop_outlined), findsOneWidget);
    });

    testWidgets('default legend shows a single precipitation icon', (tester) async {
      await pumpWithWeather(tester, ChartScheme.materialYou);

      expect(find.byIcon(Icons.ac_unit), findsNothing);
      expect(find.byIcon(Icons.water_drop_outlined), findsOneWidget);
    });

    testWidgets('the default scheme keeps the Material You card', (tester) async {
      await pumpWithWeather(tester, ChartScheme.materialYou);

      expect(cardColor(tester), isNot(const Color(0xFFFFFFFF)));
      expect(cardColor(tester), isNot(const Color(0xFFF6F6F7)));
    });

    testWidgets('picker marks only the active scheme as selected', (tester) async {
      await tester.pumpWidget(appWith(scheme: ChartScheme.thermal));
      await openPicker(tester);

      bool? selectedOf(String id) =>
          tester.widget<Semantics>(byA11yId(id)).properties.selected;
      expect(selectedOf(A11yIds.schemeOptionThermal), isTrue);
      expect(selectedOf(A11yIds.schemeOptionDefault), isFalse);
      expect(selectedOf(A11yIds.schemeOptionHighContrast), isFalse);
    });

    testWidgets('tapping a scheme reports the choice and closes the sheet',
        (tester) async {
      ChartScheme? picked;
      await tester.pumpWidget(appWith(onChanged: (s) => picked = s));
      await openPicker(tester);

      await tester.tap(byA11yId(A11yIds.schemeOptionThermal));
      await tester.pumpAndSettle();

      expect(picked, ChartScheme.thermal);
      expect(find.text('Color scheme'), findsNothing);
    });

    testWidgets('the active scheme is exposed as selected', (tester) async {
      await tester.pumpWidget(appWith(scheme: ChartScheme.highContrast));
      await openPicker(tester);

      Semantics semanticsFor(String id) =>
          tester.widget<Semantics>(byA11yId(id));

      // Drives both the checkmark and the E2E assertion, so it has to track
      // the active scheme rather than always reporting the default.
      expect(semanticsFor(A11yIds.schemeOptionHighContrast).properties.selected,
          isTrue);
      expect(
          semanticsFor(A11yIds.schemeOptionDefault).properties.selected, isFalse);
      expect(
          semanticsFor(A11yIds.schemeOptionThermal).properties.selected, isFalse);
    });
  });
}
