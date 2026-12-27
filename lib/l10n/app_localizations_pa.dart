// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'ਤਾਪਮਾਨ';

  @override
  String get precipitation => 'ਵਰਖਾ';

  @override
  String get cloudCover => 'ਬੱਦਲ';

  @override
  String get now => 'ਹੁਣੇ';

  @override
  String updatedAt(String time) {
    return '$time ਅੱਪਡੇਟ ਕੀਤਾ';
  }

  @override
  String minutesAgo(int count) {
    return '$count ਮਿੰਟ ਪਹਿਲਾਂ';
  }

  @override
  String get justNow => 'ਹੁਣੇ-ਹੁਣੇ';

  @override
  String get refresh => 'ਰਿਫ੍ਰੈਸ਼';

  @override
  String get settings => 'ਸੈਟਿੰਗਾਂ';

  @override
  String get location => 'ਸਥਾਨ';

  @override
  String get currentLocation => 'ਮੌਜੂਦਾ ਸਥਾਨ';

  @override
  String get setManually => 'ਹੱਥੀਂ ਸੈੱਟ ਕਰੋ';

  @override
  String get errorNoConnection => 'ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਨਹੀਂ';

  @override
  String get errorLocationUnavailable => 'ਸਥਾਨ ਉਪਲਬਧ ਨਹੀਂ';

  @override
  String get errorLoadingData => 'ਮੌਸਮ ਡਾਟਾ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ';

  @override
  String get retry => 'ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼';

  @override
  String get offline => 'ਆਫਲਾਈਨ';

  @override
  String forecastHours(int hours) {
    return '$hours ਘੰਟੇ ਦੀ ਭਵਿੱਖਬਾਣੀ';
  }

  @override
  String maxPrecipitation(String amount) {
    return 'ਵੱਧ $amount';
  }

  @override
  String maxDaylight(int percent) {
    return 'ਵੱਧ $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount ਮਿਮੀ/ਘੰਟਾ';
  }

  @override
  String get locationSourceManual => 'ਹੱਥੀਂ';

  @override
  String get daylight => 'ਦਿਨ ਦੀ ਰੌਸ਼ਨੀ';

  @override
  String weatherDataBy(String provider) {
    return '$provider ਤੋਂ ਮੌਸਮ ਡਾਟਾ (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'ਦਿਨ ਦੀ ਰੌਸ਼ਨੀ ਗਣਨਾ';

  @override
  String get sourceCode => 'GitHub \'ਤੇ ਸੋਰਸ ਕੋਡ (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'ਤਾਜ਼ਾ ਨਹੀਂ ਹੋ ਸਕਦਾ - ਕੈਸ਼ ਕੀਤਾ ਡਾਟਾ ਦਿਖਾ ਰਿਹਾ ਹੈ';

  @override
  String get loadingWeather => 'ਮੌਸਮ ਲੋਡ ਹੋ ਰਿਹਾ ਹੈ...';

  @override
  String get unableToLoadWeather => 'ਮੌਸਮ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕਦਾ';

  @override
  String get unknownLocation => 'ਅਣਜਾਣ';

  @override
  String get locationServicesOff =>
      'ਸਥਾਨ ਬੰਦ ਹੈ। ਡਿਵਾਈਸ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਯੋਗ ਕਰੋ।';

  @override
  String get locationPermissionDenied =>
      'ਸਥਾਨ ਦੀ ਇਜਾਜ਼ਤ ਰੱਦ। ਐਪ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਯੋਗ ਕਰੋ।';

  @override
  String get widgetBackgroundRestricted =>
      'ਵਿਜੇਟ ਬੈਕਗ੍ਰਾਊਂਡ ਵਿੱਚ ਅੱਪਡੇਟ ਨਹੀਂ ਹੋ ਸਕਦਾ। ਐਪ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਬੈਕਗ੍ਰਾਊਂਡ ਵਰਤੋਂ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ।';

  @override
  String get searchConnectionError =>
      'ਖੋਜ ਨਹੀਂ ਹੋ ਸਕਦੀ - ਆਪਣਾ ਕਨੈਕਸ਼ਨ ਚੈੱਕ ਕਰੋ';

  @override
  String get selectLocation => 'ਟਿਕਾਣਾ ਚੁਣੋ';

  @override
  String get chooseCity => 'ਆਪਣਾ ਸ਼ਹਿਰ ਚੁਣੋ';

  @override
  String get locationUnavailable => 'ਤੁਹਾਡਾ ਟਿਕਾਣਾ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';

  @override
  String get useMyLocation => 'ਮੇਰਾ ਟਿਕਾਣਾ ਵਰਤੋ';

  @override
  String get searchCityHint => 'ਸ਼ਹਿਰ ਲੱਭੋ...';

  @override
  String get noCitiesFound => 'ਕੋਈ ਸ਼ਹਿਰ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get clearSearch => 'ਖੋਜ ਸਾਫ਼ ਕਰੋ';

  @override
  String get hourlyChartLabel => '48 ਘੰਟੇ ਦਾ ਮੌਸਮ ਪੂਰਵ-ਅਨੁਮਾਨ ਚਾਰਟ';

  @override
  String get weeklyChartLabel => '7 ਦਿਨ ਦਾ ਮੌਸਮ ਪੂਰਵ-ਅਨੁਮਾਨ ਚਾਰਟ';

  @override
  String get theme => 'ਥੀਮ';

  @override
  String get themeSystem => 'ਸਿਸਟਮ ਡਿਫੌਲਟ';

  @override
  String get themeLight => 'ਲਾਈਟ';

  @override
  String get themeDark => 'ਡਾਰਕ';

  @override
  String get colorScheme => 'ਰੰਗ ਸਕੀਮ';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'ਥਰਮਲ';

  @override
  String get colorSchemeHighContrast => 'ਉੱਚ ਕੰਟਰਾਸਟ';

  @override
  String get deviceLocation => 'ਡਿਵਾਈਸ ਟਿਕਾਣਾ';

  @override
  String get recentLocations => 'ਹਾਲੀਆ';

  @override
  String get addWidgetPrompt => 'ਪੂਰਵ-ਅਨੁਮਾਨ ਨੂੰ ਹੋਮ ਸਕ੍ਰੀਨ \'ਤੇ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get addWidgetHourly => '48 ਘੰਟੇ';

  @override
  String get addWidgetWeekly => '7 ਦਿਨ';

  @override
  String get addWidgetManual =>
      'ਹੋਮ ਸਕ੍ਰੀਨ \'ਤੇ ਖਾਲੀ ਥਾਂ ਨੂੰ ਦਬਾ ਕੇ ਰੱਖੋ, ਵਿਜੇਟ \'ਤੇ ਟੈਪ ਕਰੋ, ਫਿਰ Meteograph ਚੁਣੋ।';
}
