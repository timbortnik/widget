// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Temperatura';

  @override
  String get precipitation => 'Oborine';

  @override
  String get cloudCover => 'Naoblaka';

  @override
  String get now => 'Sada';

  @override
  String updatedAt(String time) {
    return 'Ažurirano $time';
  }

  @override
  String minutesAgo(int count) {
    return 'prije $count min';
  }

  @override
  String get justNow => 'Upravo sada';

  @override
  String get refresh => 'Osvježi';

  @override
  String get settings => 'Postavke';

  @override
  String get location => 'Lokacija';

  @override
  String get currentLocation => 'Trenutna lokacija';

  @override
  String get setManually => 'Postavi ručno';

  @override
  String get errorNoConnection => 'Nema internetske veze';

  @override
  String get errorLocationUnavailable => 'Lokacija nedostupna';

  @override
  String get errorLoadingData => 'Nije moguće učitati vremenske podatke';

  @override
  String get retry => 'Pokušaj ponovo';

  @override
  String get offline => 'OFFLINE';

  @override
  String forecastHours(int hours) {
    return 'Prognoza za $hours sati';
  }

  @override
  String maxPrecipitation(String amount) {
    return 'Maks $amount';
  }

  @override
  String maxDaylight(int percent) {
    return 'Maks $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount mm/h';
  }

  @override
  String get locationSourceManual => 'Ručno';

  @override
  String get daylight => 'Dnevno svjetlo';

  @override
  String weatherDataBy(String provider) {
    return 'Vremenski podaci od $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Dnevno svjetlo izračunato';

  @override
  String get sourceCode => 'Izvorni kod na GitHubu (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Nije moguće osvježiti - prikazuju se spremljeni podaci';

  @override
  String get loadingWeather => 'Učitavanje vremena...';

  @override
  String get unableToLoadWeather => 'Nije moguće učitati vrijeme';

  @override
  String get unknownLocation => 'Nepoznato';

  @override
  String get locationServicesOff =>
      'Lokacija je isključena. Omogućite u postavkama uređaja.';

  @override
  String get locationPermissionDenied =>
      'Dozvola za lokaciju odbijena. Omogućite u postavkama aplikacije.';

  @override
  String get widgetBackgroundRestricted =>
      'Widget se ne može ažurirati u pozadini. Dopustite korištenje u pozadini u postavkama aplikacije.';

  @override
  String get searchConnectionError =>
      'Nije moguće pretraživati - provjerite vezu';

  @override
  String get selectLocation => 'Odaberite lokaciju';

  @override
  String get chooseCity => 'Odaberite svoj grad';

  @override
  String get locationUnavailable => 'Vaša lokacija nije dostupna';

  @override
  String get useMyLocation => 'Koristi moju lokaciju';

  @override
  String get searchCityHint => 'Pretraži grad...';

  @override
  String get noCitiesFound => 'Nema pronađenih gradova';

  @override
  String get clearSearch => 'Očisti pretraživanje';

  @override
  String get hourlyChartLabel => 'Grafikon vremenske prognoze za 48 sati';

  @override
  String get weeklyChartLabel => 'Grafikon vremenske prognoze za 7 dana';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Zadano sustavom';

  @override
  String get themeLight => 'Svijetla';

  @override
  String get themeDark => 'Tamna';

  @override
  String get colorScheme => 'Shema boja';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Termalna';

  @override
  String get colorSchemeHighContrast => 'Visoki kontrast';

  @override
  String get deviceLocation => 'Lokacija uređaja';

  @override
  String get recentLocations => 'Nedavno';

  @override
  String get addWidgetPrompt => 'Dodajte prognozu na početni zaslon';

  @override
  String get addWidgetHourly => '48 sati';

  @override
  String get addWidgetWeekly => '7 dana';

  @override
  String get addWidgetManual =>
      'Dodirnite i zadržite prazno mjesto na početnom zaslonu, odaberite Widgeti, a zatim Meteograph.';
}
