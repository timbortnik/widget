// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Icelandic (`is`).
class AppLocalizationsIs extends AppLocalizations {
  AppLocalizationsIs([String locale = 'is']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Hitastig';

  @override
  String get precipitation => 'Úrkoma';

  @override
  String get cloudCover => 'Skýjahula';

  @override
  String get now => 'Núna';

  @override
  String updatedAt(String time) {
    return 'Uppfært $time';
  }

  @override
  String minutesAgo(int count) {
    return 'fyrir $count mín';
  }

  @override
  String get justNow => 'Rétt í þessu';

  @override
  String get refresh => 'Uppfæra';

  @override
  String get settings => 'Stillingar';

  @override
  String get location => 'Staðsetning';

  @override
  String get currentLocation => 'Núverandi staðsetning';

  @override
  String get setManually => 'Stilla handvirkt';

  @override
  String get errorNoConnection => 'Engin nettenging';

  @override
  String get errorLocationUnavailable => 'Staðsetning ekki tiltæk';

  @override
  String get errorLoadingData => 'Gat ekki hlaðið veðurgögnum';

  @override
  String get retry => 'Reyna aftur';

  @override
  String get offline => 'ÓTENGT';

  @override
  String forecastHours(int hours) {
    return '$hours tíma spá';
  }

  @override
  String maxPrecipitation(String amount) {
    return 'Hám $amount';
  }

  @override
  String maxDaylight(int percent) {
    return 'Hám $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount mm/klst';
  }

  @override
  String get locationSourceManual => 'Handvirkt';

  @override
  String get daylight => 'Dagsbirta';

  @override
  String weatherDataBy(String provider) {
    return 'Veðurgögn frá $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Dagsbirta reiknuð';

  @override
  String get sourceCode => 'Frumkóði á GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError => 'Ekki tókst að uppfæra - sýni vistuð gögn';

  @override
  String get loadingWeather => 'Hleð veðri...';

  @override
  String get unableToLoadWeather => 'Ekki tókst að hlaða veðri';

  @override
  String get unknownLocation => 'Óþekkt';

  @override
  String get locationServicesOff =>
      'Slökkt er á staðsetningu. Virkja í stillingum tækis.';

  @override
  String get locationPermissionDenied =>
      'Staðsetningarheimild hafnað. Virkja í stillingum forrits.';

  @override
  String get widgetBackgroundRestricted =>
      'Græjan getur ekki uppfærst í bakgrunni. Leyfðu notkun í bakgrunni í stillingum forrits.';

  @override
  String get searchConnectionError => 'Ekki tókst að leita - athugaðu tengingu';

  @override
  String get selectLocation => 'Veldu staðsetningu';

  @override
  String get chooseCity => 'Veldu borgina þína';

  @override
  String get locationUnavailable => 'Staðsetning þín er ekki tiltæk';

  @override
  String get useMyLocation => 'Nota staðsetningu mína';

  @override
  String get searchCityHint => 'Leita að borg...';

  @override
  String get noCitiesFound => 'Engar borgir fundust';

  @override
  String get clearSearch => 'Hreinsa leit';

  @override
  String get hourlyChartLabel => 'Veðurspárit fyrir 48 klukkustundir';

  @override
  String get weeklyChartLabel => 'Veðurspárit fyrir 7 daga';

  @override
  String get theme => 'Þema';

  @override
  String get themeSystem => 'Sjálfgefið kerfi';

  @override
  String get themeLight => 'Ljóst';

  @override
  String get themeDark => 'Dökkt';

  @override
  String get colorScheme => 'Litastef';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Hita';

  @override
  String get colorSchemeHighContrast => 'Mikil birtuskil';

  @override
  String get deviceLocation => 'Staðsetning tækis';

  @override
  String get recentLocations => 'Nýlegt';

  @override
  String get addWidgetPrompt => 'Bættu spánni við heimaskjáinn';

  @override
  String get addWidgetHourly => '48 klst.';

  @override
  String get addWidgetWeekly => '7 dagar';

  @override
  String get addWidgetManual =>
      'Haltu fingri á auðu svæði á heimaskjánum, ýttu á Græjur og veldu Meteograph.';
}
