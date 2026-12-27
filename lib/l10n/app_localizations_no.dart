// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian (`no`).
class AppLocalizationsNo extends AppLocalizations {
  AppLocalizationsNo([String locale = 'no']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Temperatur';

  @override
  String get precipitation => 'Nedbør';

  @override
  String get cloudCover => 'Skydekke';

  @override
  String get now => 'Nå';

  @override
  String updatedAt(String time) {
    return 'Oppdatert $time';
  }

  @override
  String minutesAgo(int count) {
    return '$count min siden';
  }

  @override
  String get justNow => 'Akkurat nå';

  @override
  String get refresh => 'Oppdater';

  @override
  String get settings => 'Innstillinger';

  @override
  String get location => 'Plassering';

  @override
  String get currentLocation => 'Nåværende plassering';

  @override
  String get setManually => 'Angi manuelt';

  @override
  String get errorNoConnection => 'Ingen internettforbindelse';

  @override
  String get errorLocationUnavailable => 'Plassering utilgjengelig';

  @override
  String get errorLoadingData => 'Kunne ikke laste værdata';

  @override
  String get retry => 'Prøv igjen';

  @override
  String get offline => 'FRAKOBLET';

  @override
  String forecastHours(int hours) {
    return '$hours-timers prognose';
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
    return '$amount mm/t';
  }

  @override
  String get locationSourceManual => 'Manuell';

  @override
  String get daylight => 'Dagslys';

  @override
  String weatherDataBy(String provider) {
    return 'Værdata fra $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Dagslys beregnet';

  @override
  String get sourceCode => 'Kildekode på GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError => 'Kan ikke oppdatere - viser bufrede data';

  @override
  String get loadingWeather => 'Laster vær...';

  @override
  String get unableToLoadWeather => 'Kan ikke laste vær';

  @override
  String get unknownLocation => 'Ukjent';

  @override
  String get locationServicesOff =>
      'Plassering er slått av. Aktiver i enhetsinnstillinger.';

  @override
  String get locationPermissionDenied =>
      'Plasseringstillatelse avslått. Aktiver i appinnstillinger.';

  @override
  String get widgetBackgroundRestricted =>
      'Modulen kan ikke oppdateres i bakgrunnen. Tillat bakgrunnsbruk i appinnstillinger.';

  @override
  String get searchConnectionError => 'Kan ikke søke - sjekk tilkoblingen';

  @override
  String get selectLocation => 'Velg plassering';

  @override
  String get chooseCity => 'Velg byen din';

  @override
  String get locationUnavailable => 'Posisjonen din er ikke tilgjengelig';

  @override
  String get useMyLocation => 'Bruk min posisjon';

  @override
  String get searchCityHint => 'Søk by...';

  @override
  String get noCitiesFound => 'Fant ingen byer';

  @override
  String get clearSearch => 'Tøm søk';

  @override
  String get hourlyChartLabel => '48-timers værvarseldiagram';

  @override
  String get weeklyChartLabel => '7-dagers værvarseldiagram';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Systemstandard';

  @override
  String get themeLight => 'Lyst';

  @override
  String get themeDark => 'Mørkt';

  @override
  String get colorScheme => 'Fargeskjema';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Termisk';

  @override
  String get colorSchemeHighContrast => 'Høy kontrast';

  @override
  String get deviceLocation => 'Enhetens posisjon';

  @override
  String get recentLocations => 'Nylige';

  @override
  String get addWidgetPrompt => 'Legg til værvarselet på startskjermen';

  @override
  String get addWidgetHourly => '48 timer';

  @override
  String get addWidgetWeekly => '7 dager';

  @override
  String get addWidgetManual =>
      'Trykk og hold på et tomt område på startskjermen, trykk på Moduler, og velg Meteograph.';
}
