// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'வெப்பநிலை';

  @override
  String get precipitation => 'மழைப்பொழிவு';

  @override
  String get cloudCover => 'மேக மூட்டம்';

  @override
  String get now => 'இப்போது';

  @override
  String updatedAt(String time) {
    return '$time புதுப்பிக்கப்பட்டது';
  }

  @override
  String minutesAgo(int count) {
    return '$count நிமிடங்கள் முன்';
  }

  @override
  String get justNow => 'இப்போதுதான்';

  @override
  String get refresh => 'புதுப்பி';

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get location => 'இடம்';

  @override
  String get currentLocation => 'தற்போதைய இடம்';

  @override
  String get setManually => 'கைமுறையாக அமை';

  @override
  String get errorNoConnection => 'இணைய இணைப்பு இல்லை';

  @override
  String get errorLocationUnavailable => 'இடம் கிடைக்கவில்லை';

  @override
  String get errorLoadingData => 'வானிலை தரவை ஏற்ற முடியவில்லை';

  @override
  String get retry => 'மீண்டும் முயற்சி';

  @override
  String get offline => 'ஆஃப்லைன்';

  @override
  String forecastHours(int hours) {
    return '$hours மணி நேர முன்னறிவிப்பு';
  }

  @override
  String maxPrecipitation(String amount) {
    return 'அதிகபட்சம் $amount';
  }

  @override
  String maxDaylight(int percent) {
    return 'அதிகபட்சம் $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount மிமீ/மணி';
  }

  @override
  String get locationSourceManual => 'கைமுறை';

  @override
  String get daylight => 'பகல் ஒளி';

  @override
  String weatherDataBy(String provider) {
    return '$provider வானிலை தரவு (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'பகல் ஒளி கணக்கிடப்பட்டது';

  @override
  String get sourceCode => 'GitHub இல் மூலக் குறியீடு (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'புதுப்பிக்க இயலவில்லை - தற்காலிகமாக சேமிக்கப்பட்ட தரவைக் காட்டுகிறது';

  @override
  String get loadingWeather => 'வானிலை ஏற்றப்படுகிறது...';

  @override
  String get unableToLoadWeather => 'வானிலையை ஏற்ற இயலவில்லை';

  @override
  String get unknownLocation => 'தெரியாத';

  @override
  String get locationServicesOff =>
      'இடம் முடக்கப்பட்டுள்ளது. சாதன அமைப்புகளில் இயக்கவும்.';

  @override
  String get locationPermissionDenied =>
      'இட அனுமதி மறுக்கப்பட்டது. ஆப் அமைப்புகளில் இயக்கவும்.';

  @override
  String get widgetBackgroundRestricted =>
      'விட்ஜெட் பின்னணியில் புதுப்பிக்க முடியாது. ஆப் அமைப்புகளில் பின்னணிப் பயன்பாட்டை அனுமதிக்கவும்.';

  @override
  String get searchConnectionError =>
      'தேட இயலவில்லை - இணைப்பைச் சரிபார்க்கவும்';

  @override
  String get selectLocation => 'இருப்பிடத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get chooseCity => 'உங்கள் நகரத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get locationUnavailable => 'உங்கள் இருப்பிடம் கிடைக்கவில்லை';

  @override
  String get useMyLocation => 'எனது இருப்பிடத்தைப் பயன்படுத்து';

  @override
  String get searchCityHint => 'நகரத்தைத் தேடு...';

  @override
  String get noCitiesFound => 'நகரங்கள் எதுவும் கிடைக்கவில்லை';

  @override
  String get clearSearch => 'தேடலை அழி';

  @override
  String get hourlyChartLabel => '48 மணிநேர வானிலை முன்னறிவிப்பு விளக்கப்படம்';

  @override
  String get weeklyChartLabel => '7 நாள் வானிலை முன்னறிவிப்பு விளக்கப்படம்';

  @override
  String get theme => 'தீம்';

  @override
  String get themeSystem => 'அமைப்பின் இயல்புநிலை';

  @override
  String get themeLight => 'வெளிர்';

  @override
  String get themeDark => 'அடர்';

  @override
  String get colorScheme => 'வண்ணத் திட்டம்';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'வெப்ப';

  @override
  String get colorSchemeHighContrast => 'அதிக மாறுபாடு';

  @override
  String get deviceLocation => 'சாதன இருப்பிடம்';

  @override
  String get recentLocations => 'சமீபத்தியவை';

  @override
  String get addWidgetPrompt => 'முன்னறிவிப்பை முகப்புத் திரையில் சேர்க்கவும்';

  @override
  String get addWidgetHourly => '48 மணிநேரம்';

  @override
  String get addWidgetWeekly => '7 நாட்கள்';

  @override
  String get addWidgetManual =>
      'முகப்புத் திரையில் காலியான இடத்தைத் தொட்டுப் பிடித்து, விட்ஜெட்கள் என்பதைத் தட்டி, Meteograph ஐத் தேர்ந்தெடுக்கவும்.';
}
