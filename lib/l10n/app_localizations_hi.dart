// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'तापमान';

  @override
  String get precipitation => 'वर्षा';

  @override
  String get cloudCover => 'बादल';

  @override
  String get now => 'अभी';

  @override
  String updatedAt(String time) {
    return '$time को अपडेट किया गया';
  }

  @override
  String minutesAgo(int count) {
    return '$count मिनट पहले';
  }

  @override
  String get justNow => 'अभी-अभी';

  @override
  String get refresh => 'रीफ्रेश';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get location => 'स्थान';

  @override
  String get currentLocation => 'वर्तमान स्थान';

  @override
  String get setManually => 'मैन्युअल सेट करें';

  @override
  String get errorNoConnection => 'इंटरनेट कनेक्शन नहीं है';

  @override
  String get errorLocationUnavailable => 'स्थान उपलब्ध नहीं';

  @override
  String get errorLoadingData => 'मौसम डेटा लोड नहीं हो सका';

  @override
  String get retry => 'पुनः प्रयास';

  @override
  String get offline => 'ऑफलाइन';

  @override
  String forecastHours(int hours) {
    return '$hours घंटे का पूर्वानुमान';
  }

  @override
  String maxPrecipitation(String amount) {
    return 'अधिकतम $amount';
  }

  @override
  String maxDaylight(int percent) {
    return 'अधिकतम $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount मिमी/घंटा';
  }

  @override
  String get locationSourceManual => 'मैन्युअल';

  @override
  String get daylight => 'दिन का प्रकाश';

  @override
  String weatherDataBy(String provider) {
    return '$provider से मौसम डेटा (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'दिन का प्रकाश गणना';

  @override
  String get sourceCode => 'GitHub पर सोर्स कोड (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'रीफ्रेश नहीं हो सका - कैश्ड डेटा दिखाया जा रहा है';

  @override
  String get loadingWeather => 'मौसम लोड हो रहा है...';

  @override
  String get unableToLoadWeather => 'मौसम लोड नहीं हो सका';

  @override
  String get unknownLocation => 'अज्ञात';

  @override
  String get locationServicesOff =>
      'स्थान बंद है। डिवाइस सेटिंग्स में सक्षम करें।';

  @override
  String get locationPermissionDenied =>
      'स्थान अनुमति अस्वीकृत। ऐप सेटिंग्स में सक्षम करें।';

  @override
  String get widgetBackgroundRestricted =>
      'विजेट बैकग्राउंड में अपडेट नहीं हो सकता। ऐप सेटिंग्स में बैकग्राउंड उपयोग की अनुमति दें।';

  @override
  String get searchConnectionError => 'खोज नहीं हो सकी - अपना कनेक्शन जांचें';

  @override
  String get selectLocation => 'स्थान चुनें';

  @override
  String get chooseCity => 'अपना शहर चुनें';

  @override
  String get locationUnavailable => 'आपका स्थान उपलब्ध नहीं है';

  @override
  String get useMyLocation => 'मेरे स्थान का उपयोग करें';

  @override
  String get searchCityHint => 'शहर खोजें...';

  @override
  String get noCitiesFound => 'कोई शहर नहीं मिला';

  @override
  String get clearSearch => 'खोज साफ़ करें';

  @override
  String get hourlyChartLabel => '48 घंटे का मौसम पूर्वानुमान चार्ट';

  @override
  String get weeklyChartLabel => '7 दिन का मौसम पूर्वानुमान चार्ट';

  @override
  String get theme => 'थीम';

  @override
  String get themeSystem => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get colorScheme => 'रंग योजना';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'थर्मल';

  @override
  String get colorSchemeHighContrast => 'उच्च कंट्रास्ट';

  @override
  String get deviceLocation => 'डिवाइस का स्थान';

  @override
  String get recentLocations => 'हाल के';

  @override
  String get addWidgetPrompt => 'पूर्वानुमान को होम स्क्रीन पर जोड़ें';

  @override
  String get addWidgetHourly => '48 घंटे';

  @override
  String get addWidgetWeekly => '7 दिन';

  @override
  String get addWidgetManual =>
      'होम स्क्रीन की खाली जगह को दबाकर रखें, विजेट पर टैप करें, फिर Meteograph चुनें।';
}
