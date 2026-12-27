// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Georgian (`ka`).
class AppLocalizationsKa extends AppLocalizations {
  AppLocalizationsKa([String locale = 'ka']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'ტემპერატურა';

  @override
  String get precipitation => 'ნალექი';

  @override
  String get cloudCover => 'ღრუბლიანობა';

  @override
  String get now => 'ახლა';

  @override
  String updatedAt(String time) {
    return 'განახლდა $time';
  }

  @override
  String minutesAgo(int count) {
    return '$count წუთის წინ';
  }

  @override
  String get justNow => 'ახლახან';

  @override
  String get refresh => 'განახლება';

  @override
  String get settings => 'პარამეტრები';

  @override
  String get location => 'მდებარეობა';

  @override
  String get currentLocation => 'მიმდინარე მდებარეობა';

  @override
  String get setManually => 'ხელით დაყენება';

  @override
  String get errorNoConnection => 'ინტერნეტ კავშირი არ არის';

  @override
  String get errorLocationUnavailable => 'მდებარეობა მიუწვდომელია';

  @override
  String get errorLoadingData => 'ამინდის მონაცემები ვერ ჩაიტვირთა';

  @override
  String get retry => 'ხელახლა ცდა';

  @override
  String get offline => 'ᲝᲤᲚᲐᲘᲜ';

  @override
  String forecastHours(int hours) {
    return '$hours საათის პროგნოზი';
  }

  @override
  String maxPrecipitation(String amount) {
    return 'მაქს $amount';
  }

  @override
  String maxDaylight(int percent) {
    return 'მაქს $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount მმ/სთ';
  }

  @override
  String get locationSourceManual => 'ხელით';

  @override
  String get daylight => 'დღის სინათლე';

  @override
  String weatherDataBy(String provider) {
    return 'ამინდის მონაცემები $provider-დან (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'დღის სინათლე გამოთვლილი';

  @override
  String get sourceCode => 'საწყისი კოდი GitHub-ზე (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'განახლება ვერ მოხერხდა - ნაჩვენებია ქეშირებული მონაცემები';

  @override
  String get loadingWeather => 'ამინდის ჩატვირთვა...';

  @override
  String get unableToLoadWeather => 'ამინდის ჩატვირთვა ვერ მოხერხდა';

  @override
  String get unknownLocation => 'უცნობი';

  @override
  String get locationServicesOff =>
      'მდებარეობა გამორთულია. ჩართეთ მოწყობილობის პარამეტრებში.';

  @override
  String get locationPermissionDenied =>
      'მდებარეობის ნებართვა უარყოფილია. ჩართეთ აპის პარამეტრებში.';

  @override
  String get widgetBackgroundRestricted =>
      'ვიჯეტი ფონურ რეჟიმში ვერ განახლდება. დაუშვით ფონური გამოყენება აპის პარამეტრებში.';

  @override
  String get searchConnectionError => 'ძიება ვერ მოხერხდა - შეამოწმეთ კავშირი';

  @override
  String get selectLocation => 'აირჩიეთ მდებარეობა';

  @override
  String get chooseCity => 'აირჩიეთ თქვენი ქალაქი';

  @override
  String get locationUnavailable => 'თქვენი მდებარეობა მიუწვდომელია';

  @override
  String get useMyLocation => 'ჩემი მდებარეობის გამოყენება';

  @override
  String get searchCityHint => 'მოძებნე ქალაქი...';

  @override
  String get noCitiesFound => 'ქალაქები ვერ მოიძებნა';

  @override
  String get clearSearch => 'ძიების გასუფთავება';

  @override
  String get hourlyChartLabel => 'ამინდის 48-საათიანი პროგნოზის დიაგრამა';

  @override
  String get weeklyChartLabel => 'ამინდის 7-დღიანი პროგნოზის დიაგრამა';

  @override
  String get theme => 'თემა';

  @override
  String get themeSystem => 'სისტემის ნაგულისხმევი';

  @override
  String get themeLight => 'ღია';

  @override
  String get themeDark => 'მუქი';

  @override
  String get colorScheme => 'ფერთა სქემა';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'თერმული';

  @override
  String get colorSchemeHighContrast => 'მაღალი კონტრასტი';

  @override
  String get deviceLocation => 'მოწყობილობის მდებარეობა';

  @override
  String get recentLocations => 'ბოლოდროინდელი';

  @override
  String get addWidgetPrompt => 'დაამატეთ პროგნოზი მთავარ ეკრანზე';

  @override
  String get addWidgetHourly => '48 საათი';

  @override
  String get addWidgetWeekly => '7 დღე';

  @override
  String get addWidgetManual =>
      'ხანგრძლივად შეეხეთ ცარიელ ადგილს მთავარ ეკრანზე, აირჩიეთ „ვიჯეტები“, შემდეგ Meteograph.';
}
