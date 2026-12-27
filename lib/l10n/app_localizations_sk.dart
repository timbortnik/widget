// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Teplota';

  @override
  String get precipitation => 'Zrážky';

  @override
  String get cloudCover => 'Oblačnosť';

  @override
  String get now => 'Teraz';

  @override
  String updatedAt(String time) {
    return 'Aktualizované $time';
  }

  @override
  String minutesAgo(int count) {
    return 'pred $count min';
  }

  @override
  String get justNow => 'Práve teraz';

  @override
  String get refresh => 'Obnoviť';

  @override
  String get settings => 'Nastavenia';

  @override
  String get location => 'Poloha';

  @override
  String get currentLocation => 'Aktuálna poloha';

  @override
  String get setManually => 'Nastaviť ručne';

  @override
  String get errorNoConnection => 'Žiadne internetové pripojenie';

  @override
  String get errorLocationUnavailable => 'Poloha nedostupná';

  @override
  String get errorLoadingData => 'Nepodarilo sa načítať údaje o počasí';

  @override
  String get retry => 'Skúsiť znova';

  @override
  String get offline => 'OFFLINE';

  @override
  String forecastHours(int hours) {
    return 'Predpoveď na $hours hod';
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
    return '$amount mm/hod';
  }

  @override
  String get locationSourceManual => 'Ručne';

  @override
  String get daylight => 'Denné svetlo';

  @override
  String weatherDataBy(String provider) {
    return 'Údaje o počasí od $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Denné svetlo vypočítané';

  @override
  String get sourceCode => 'Zdrojový kód na GitHube (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Nie je možné obnoviť - zobrazujú sa uložené údaje';

  @override
  String get loadingWeather => 'Načítava sa počasie...';

  @override
  String get unableToLoadWeather => 'Nie je možné načítať počasie';

  @override
  String get unknownLocation => 'Neznáme';

  @override
  String get locationServicesOff =>
      'Poloha je vypnutá. Povoľte v nastaveniach zariadenia.';

  @override
  String get locationPermissionDenied =>
      'Povolenie na prístup k polohe zamietnuté. Povoľte v nastaveniach aplikácie.';

  @override
  String get widgetBackgroundRestricted =>
      'Miniaplikácia sa nemôže aktualizovať na pozadí. Povoľte používanie na pozadí v nastaveniach aplikácie.';

  @override
  String get searchConnectionError =>
      'Nie je možné vyhľadávať - skontrolujte pripojenie';

  @override
  String get selectLocation => 'Vyberte umiestnenie';

  @override
  String get chooseCity => 'Vyberte svoje mesto';

  @override
  String get locationUnavailable => 'Vaša poloha nie je dostupná';

  @override
  String get useMyLocation => 'Použiť moju polohu';

  @override
  String get searchCityHint => 'Hľadať mesto...';

  @override
  String get noCitiesFound => 'Nenašli sa žiadne mestá';

  @override
  String get clearSearch => 'Vymazať vyhľadávanie';

  @override
  String get hourlyChartLabel => 'Graf predpovede počasia na 48 hodín';

  @override
  String get weeklyChartLabel => 'Graf predpovede počasia na 7 dní';

  @override
  String get theme => 'Motív';

  @override
  String get themeSystem => 'Predvolené systémom';

  @override
  String get themeLight => 'Svetlý';

  @override
  String get themeDark => 'Tmavý';

  @override
  String get colorScheme => 'Farebná schéma';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Termálne';

  @override
  String get colorSchemeHighContrast => 'Vysoký kontrast';

  @override
  String get deviceLocation => 'Poloha zariadenia';

  @override
  String get recentLocations => 'Nedávne';

  @override
  String get addWidgetPrompt => 'Pridajte si predpoveď na plochu';

  @override
  String get addWidgetHourly => '48 hodín';

  @override
  String get addWidgetWeekly => '7 dní';

  @override
  String get addWidgetManual =>
      'Pridržte prst na prázdnom mieste plochy, klepnite na Miniaplikácie a vyberte Meteograph.';
}
