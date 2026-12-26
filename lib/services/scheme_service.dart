import 'package:flutter/painting.dart';

import '../theme/app_theme.dart';
import 'widget_store.dart';

/// A chart colour scheme the user can pick for the meteogram.
///
/// The scheme is orthogonal to the light/dark theme: every scheme defines both
/// variants natively, so choosing one never overrides the theme choice. The
/// chart is affected, plus — for the fixed schemes — the card it sits on and
/// that card's header; all other app chrome stays on Material You.
///
/// [id] is the wire value shared with Kotlin; it must stay in sync with
/// `ChartSchemes` (`ChartSchemes.kt`), which resolves it during rendering.
enum ChartScheme {
  /// Material You on Android 12+, built-in presets below it. Stored as
  /// 'default' because it was the default when users first saved it.
  materialYou('default'),

  /// Colours follow the temperature.
  thermal('thermal'),

  /// Maximum-contrast palette: pure black/white grounds, widened strokes.
  highContrast('contrast');

  const ChartScheme(this.id);

  /// Used when no (or an unknown) scheme is stored: new installs, and users
  /// who never picked one. Mirrors `ChartSchemes.palette` in Kotlin.
  static const ChartScheme fallback = thermal;

  /// Value persisted in the shared store and read by the native renderer.
  final String id;

  /// Absolute temperature colour scale as (°C, colour) stops, ascending, or
  /// null when the scheme draws temperature in a single colour. Mirrors
  /// `temperatureScale` in `ChartSchemes.kt`; the two must change together.
  List<(double, Color)>? temperatureScale({required bool isDark}) {
    if (this != thermal) return null;
    return isDark
        ? const [
            (-20.0, Color(0xFFB8A8F0)),
            (0.0, Color(0xFF8FC9E0)),
            (20.0, Color(0xFFD8D4DC)),
            (40.0, Color(0xFFF2708A)),
          ]
        : const [
            (-20.0, Color(0xFF2B2A7A)),
            (0.0, Color(0xFF0E4F69)),
            (20.0, Color(0xFF333A4D)),
            (40.0, Color(0xFFA31F4D)),
          ];
  }

  /// Colour for [celsius] on [temperatureScale], interpolated per channel as
  /// the chart's SVG gradient does and clamped at both ends; null when the
  /// scheme has no scale.
  Color? temperatureColor(double celsius, {required bool isDark}) =>
      _colorOnScale(temperatureScale(isDark: isDark), celsius);

  /// Absolute scale colouring the daylight bars (and the legend's sun) by
  /// temperature, as (°C, colour) stops; null when the sun has one colour.
  /// Mirrors `daylightScale` in `ChartSchemes.kt`.
  List<(double, Color)>? daylightScale({required bool isDark}) {
    if (this != thermal) return null;
    return isDark
        ? const [(-20.0, Color(0xFFE09060)), (40.0, Color(0xFFF2D45C))]
        : const [(-20.0, Color(0xFFD9864F)), (40.0, Color(0xFFFF8F00))];
  }

  /// Scale moving the card ground with the current temperature, as (°C,
  /// colour) stops; null when the ground is fixed. Mirrors
  /// `groundScale` in `ChartSchemes.kt`.
  List<(double, Color)>? groundScale({required bool isDark}) {
    if (this != thermal) return null;
    return isDark
        ? const [(-20.0, Color(0xFF1D0C0C)), (20.0, Color(0xFF111111)), (40.0, Color(0xFF0B111E))]
        : const [(-20.0, Color(0xFFFAF3F5)), (20.0, Color(0xFFF6F6F7)), (40.0, Color(0xFFF0F6FA))];
  }

  /// Card ground for the current [celsius]; null keeps the fixed card colour.
  Color? groundColor(double celsius, {required bool isDark}) =>
      _colorOnScale(groundScale(isDark: isDark), celsius);

  /// Sun colour for [celsius] on [daylightScale]; null without a scale.
  Color? daylightColor(double celsius, {required bool isDark}) =>
      _colorOnScale(daylightScale(isDark: isDark), celsius);

  static Color? _colorOnScale(List<(double, Color)>? scale, double celsius) {
    if (scale == null) return null;
    if (celsius <= scale.first.$1) return scale.first.$2;
    if (celsius >= scale.last.$1) return scale.last.$2;
    final upper = scale.indexWhere((stop) => stop.$1 >= celsius);
    final (t0, c0) = scale[upper - 1];
    final (t1, c1) = scale[upper];
    return Color.lerp(c0, c1, (celsius - t0) / (t1 - t0));
  }

  /// Colour for snow when the scheme splits precipitation by phase (rain
  /// then takes `precipitationBar`), or null when all precipitation shares
  /// one colour. Mirrors `snowBar` in `ChartSchemes.kt`.
  Color? snowColor({required bool isDark}) {
    if (this != thermal) return null;
    return isDark ? const Color(0xFFEEF3F7) : const Color(0xFF64788F);
  }

  /// Colours for the weather card (background, big temperature, legend),
  /// derived from the Material You [base].
  ///
  /// [materialYou] keeps them. The fixed schemes are tuned for their own
  /// ground and paint it into the chart, so the card must match, and the
  /// header must echo the chart — temperature like the line, legend icons in
  /// the bar colours. Mirrors the palettes in `ChartSchemes.kt`; the two must
  /// change together.
  MeteogramColors cardColors(MeteogramColors base, {required bool isDark}) {
    switch (this) {
      case materialYou:
        return base;
      case thermal:
        return base.copyWith(
          cardBackground: isDark ? const Color(0xFF2A1D2E) : const Color(0xFFF6F6F7),
          temperatureLine: isDark ? const Color(0xFF8FC9E0) : const Color(0xFF0E4F69),
          primaryText: isDark ? const Color(0xFFECEFF4) : const Color(0xFF2E3440),
          daylightIcon: isDark ? const Color(0xFFE09060) : const Color(0xFFD9864F),
          precipitationBar: isDark ? const Color(0xFF5B8DEF) : const Color(0xFF1F4FB0),
        );
      case highContrast:
        const white = Color(0xFFFFFFFF);
        const black = Color(0xFF000000);
        return base.copyWith(
          cardBackground: isDark ? black : white,
          temperatureLine: isDark ? white : black,
          primaryText: isDark ? white : black,
          daylightIcon: isDark ? const Color(0xFFE6B84A) : const Color(0xFFC87000),
          precipitationBar: isDark ? const Color(0xFF4FC3F7) : const Color(0xFF0B4FA8),
        );
    }
  }
}

/// Persists the user's chart colour scheme choice.
///
/// The choice drives both the in-app chart and the home-screen widget, which
/// are rendered by the same native code, so it is stored in [WidgetStore]
/// (`HomeWidgetPreferences`) — the same store the native renderer reads.
class SchemeService {
  /// Storage key holding the serialized [ChartScheme].
  static const String _prefKey = 'color_scheme';

  /// Loads the saved scheme, defaulting to [ChartScheme.fallback].
  Future<ChartScheme> load() async {
    return fromId(await WidgetStore.getWidgetData<String>(_prefKey));
  }

  /// Persists [scheme] for future launches in the shared widget store.
  Future<void> save(ChartScheme scheme) async {
    await WidgetStore.saveWidgetData<String>(_prefKey, scheme.id);
  }

  /// Maps a stored id back to a scheme, falling back to [ChartScheme.fallback] for null
  /// or unrecognized values (e.g. a pref written by a newer version).
  static ChartScheme fromId(String? id) {
    for (final scheme in ChartScheme.values) {
      if (scheme.id == id) return scheme;
    }
    return ChartScheme.fallback;
  }
}
