// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Temperature';

  @override
  String get precipitation => 'Precipitation';

  @override
  String get cloudCover => 'Cloud cover';

  @override
  String get now => 'Now';

  @override
  String updatedAt(String time) {
    return 'Updated $time';
  }

  @override
  String minutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String get justNow => 'Just now';

  @override
  String get refresh => 'Refresh';

  @override
  String get settings => 'Settings';

  @override
  String get location => 'Location';

  @override
  String get currentLocation => 'Current location';

  @override
  String get setManually => 'Set manually';

  @override
  String get errorNoConnection => 'No internet connection';

  @override
  String get errorLocationUnavailable => 'Location unavailable';

  @override
  String get errorLoadingData => 'Could not load weather data';

  @override
  String get retry => 'Retry';

  @override
  String get offline => 'OFFLINE';

  @override
  String forecastHours(int hours) {
    return '$hours-Hour Forecast';
  }

  @override
  String maxPrecipitation(String amount) {
    return 'Max $amount';
  }

  @override
  String maxDaylight(int percent) {
    return 'Max $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount mm/h';
  }

  @override
  String get locationSourceManual => 'Manual';

  @override
  String get daylight => 'Daylight';

  @override
  String weatherDataBy(String provider) {
    return 'Weather data by $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Daylight derived';

  @override
  String get sourceCode => 'Source code on GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError => 'Unable to refresh - showing cached data';

  @override
  String get loadingWeather => 'Loading weather...';

  @override
  String get unableToLoadWeather => 'Unable to load weather';

  @override
  String get unknownLocation => 'Unknown';

  @override
  String get locationServicesOff =>
      'Location is off. Enable in device settings.';

  @override
  String get locationPermissionDenied =>
      'Location permission denied. Enable in app settings.';

  @override
  String get widgetBackgroundRestricted =>
      'The widget can\'t update in the background. Allow background usage in app settings.';

  @override
  String get searchConnectionError =>
      'Unable to search - check your connection';

  @override
  String get selectLocation => 'Select Location';

  @override
  String get chooseCity => 'Choose your city';

  @override
  String get locationUnavailable => 'Your location isn\'t available';

  @override
  String get useMyLocation => 'Use my location';

  @override
  String get searchCityHint => 'Search city...';

  @override
  String get noCitiesFound => 'No cities found';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get hourlyChartLabel => '48-hour weather forecast chart';

  @override
  String get weeklyChartLabel => '7-day weather forecast chart';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get colorScheme => 'Color scheme';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Thermal';

  @override
  String get colorSchemeHighContrast => 'High contrast';

  @override
  String get deviceLocation => 'Device location';

  @override
  String get recentLocations => 'Recent';

  @override
  String get addWidgetPrompt => 'Add the forecast to your home screen';

  @override
  String get addWidgetHourly => '48 hours';

  @override
  String get addWidgetWeekly => '7 days';

  @override
  String get addWidgetManual =>
      'Touch and hold an empty spot on your home screen, tap Widgets, then choose Meteograph.';
}
