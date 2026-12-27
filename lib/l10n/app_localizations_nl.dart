// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Temperatuur';

  @override
  String get precipitation => 'Neerslag';

  @override
  String get cloudCover => 'Bewolking';

  @override
  String get now => 'Nu';

  @override
  String updatedAt(String time) {
    return 'Bijgewerkt $time';
  }

  @override
  String minutesAgo(int count) {
    return '$count min geleden';
  }

  @override
  String get justNow => 'Zojuist';

  @override
  String get refresh => 'Vernieuwen';

  @override
  String get settings => 'Instellingen';

  @override
  String get location => 'Locatie';

  @override
  String get currentLocation => 'Huidige locatie';

  @override
  String get setManually => 'Handmatig instellen';

  @override
  String get errorNoConnection => 'Geen internetverbinding';

  @override
  String get errorLocationUnavailable => 'Locatie niet beschikbaar';

  @override
  String get errorLoadingData => 'Kan weergegevens niet laden';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get offline => 'OFFLINE';

  @override
  String forecastHours(int hours) {
    return '$hours-uurs voorspelling';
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
    return '$amount mm/u';
  }

  @override
  String get locationSourceManual => 'Handmatig';

  @override
  String get daylight => 'Daglicht';

  @override
  String weatherDataBy(String provider) {
    return 'Weergegevens van $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Daglicht berekend';

  @override
  String get sourceCode => 'Broncode op GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Kan niet vernieuwen - toont opgeslagen gegevens';

  @override
  String get loadingWeather => 'Weer laden...';

  @override
  String get unableToLoadWeather => 'Kan weer niet laden';

  @override
  String get unknownLocation => 'Onbekend';

  @override
  String get locationServicesOff =>
      'Locatie staat uit. Schakel in via apparaatinstellingen.';

  @override
  String get locationPermissionDenied =>
      'Locatietoestemming geweigerd. Schakel in via app-instellingen.';

  @override
  String get widgetBackgroundRestricted =>
      'De widget kan niet op de achtergrond bijwerken. Sta achtergrondgebruik toe via app-instellingen.';

  @override
  String get searchConnectionError =>
      'Kan niet zoeken - controleer je verbinding';

  @override
  String get selectLocation => 'Selecteer locatie';

  @override
  String get chooseCity => 'Kies je stad';

  @override
  String get locationUnavailable => 'Je locatie is niet beschikbaar';

  @override
  String get useMyLocation => 'Mijn locatie gebruiken';

  @override
  String get searchCityHint => 'Zoek stad...';

  @override
  String get noCitiesFound => 'Geen steden gevonden';

  @override
  String get clearSearch => 'Zoekopdracht wissen';

  @override
  String get hourlyChartLabel => 'Weersverwachtingsgrafiek van 48 uur';

  @override
  String get weeklyChartLabel => 'Weersverwachtingsgrafiek van 7 dagen';

  @override
  String get theme => 'Thema';

  @override
  String get themeSystem => 'Systeemstandaard';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Donker';

  @override
  String get colorScheme => 'Kleurenschema';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Thermisch';

  @override
  String get colorSchemeHighContrast => 'Hoog contrast';

  @override
  String get deviceLocation => 'Apparaatlocatie';

  @override
  String get recentLocations => 'Recent';

  @override
  String get addWidgetPrompt => 'Zet de weersverwachting op je startscherm';

  @override
  String get addWidgetHourly => '48 uur';

  @override
  String get addWidgetWeekly => '7 dagen';

  @override
  String get addWidgetManual =>
      'Houd een lege plek op je startscherm ingedrukt, tik op Widgets en kies Meteograph.';
}
