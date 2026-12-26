import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'widget_store.dart';

/// Whether a widget is on the home screen and, if not, how to get one there.
/// Names mirror `WidgetUtils.widgetPlacement` on the native side.
enum WidgetPlacement {
  /// At least one widget is placed.
  placed,

  /// None placed; the launcher can add one from within the app.
  canPin,

  /// None placed; the user has to add it from the launcher.
  manual,
}

/// Service for updating the home screen widget.
///
/// Note: SVG generation and weather fetching are handled natively in Kotlin.
/// This service only handles widget metadata updates and triggering refreshes.
class WidgetService {
  static const _androidWidgetName = 'MeteogramWidgetProvider';
  static const _androidWeeklyWidgetName = 'MeteogramWeeklyWidgetProvider';
  static const _iosWidgetName = 'MeteogramWidget';
  static const _channel = MethodChannel('org.bortnik.meteogram/svg');

  /// Whether a placed widget can't refresh in the background because the user
  /// set this app's battery usage to "Restricted" (background usage off).
  /// See `WidgetUtils.isWidgetBackgroundRestricted` on the native side.
  ///
  /// False when the check fails: a missing hint is better than a wrong one.
  Future<bool> isBackgroundRestricted() async {
    try {
      return await _channel.invokeMethod<bool>('isWidgetBackgroundRestricted') ?? false;
    } on PlatformException catch (e) {
      debugPrint('isWidgetBackgroundRestricted failed: ${e.message}');
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Whether a widget is placed, and how the app can offer one if not.
  ///
  /// [WidgetPlacement.placed] when the check fails: no offer is better than
  /// offering a widget the user already has.
  Future<WidgetPlacement> getPlacement() async {
    try {
      final name = await _channel.invokeMethod<String>('getWidgetPlacement');
      return WidgetPlacement.values.asNameMap()[name] ?? WidgetPlacement.placed;
    } on PlatformException catch (e) {
      debugPrint('getWidgetPlacement failed: ${e.message}');
      return WidgetPlacement.placed;
    } on MissingPluginException {
      return WidgetPlacement.placed;
    }
  }

  /// Ask the launcher to show its "add widget" dialog for the 48-hour widget,
  /// or the 7-day one if [weekly]. False when it can't show one; true doesn't
  /// mean the user accepted.
  Future<bool> requestPin({required bool weekly}) async {
    try {
      return await _channel.invokeMethod<bool>('requestPinWidget', {'weekly': weekly}) ?? false;
    } on PlatformException catch (e) {
      debugPrint('requestPinWidget failed: ${e.message}');
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Switch from the app to the home screen.
  Future<void> goHome() async {
    try {
      await _channel.invokeMethod<void>('goHome');
    } on PlatformException catch (e) {
      debugPrint('goHome failed: ${e.message}');
    } on MissingPluginException {
      // Staying in the app is fine.
    }
  }

  /// Trigger a native widget update for all provider variants.
  /// The native code will generate SVGs from cached weather data.
  Future<void> triggerWidgetUpdate() async {
    try {
      await WidgetStore.updateWidget(
        androidName: _androidWidgetName,
        iOSName: _iosWidgetName,
      );
      await WidgetStore.updateWidget(androidName: _androidWeeklyWidgetName);
      debugPrint('Triggered native widget update');
    } catch (e) {
      debugPrint('Error triggering widget update: $e');
    }
  }

  /// Check if widget was resized and clear the flag.
  /// Returns true if widget needs re-rendering.
  Future<bool> checkAndClearResizeFlag() async {
    try {
      final resized = await WidgetStore.getWidgetData<bool>('widget_resized');
      if (resized == true) {
        await WidgetStore.saveWidgetData<bool>('widget_resized', false);
        debugPrint('Widget was resized');
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error checking resize flag: $e');
      return false;
    }
  }
}
