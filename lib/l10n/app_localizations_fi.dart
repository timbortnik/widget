// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Lämpötila';

  @override
  String get precipitation => 'Sademäärä';

  @override
  String get cloudCover => 'Pilvisyys';

  @override
  String get now => 'Nyt';

  @override
  String updatedAt(String time) {
    return 'Päivitetty $time';
  }

  @override
  String minutesAgo(int count) {
    return '$count min sitten';
  }

  @override
  String get justNow => 'Juuri nyt';

  @override
  String get refresh => 'Päivitä';

  @override
  String get settings => 'Asetukset';

  @override
  String get location => 'Sijainti';

  @override
  String get currentLocation => 'Nykyinen sijainti';

  @override
  String get setManually => 'Aseta manuaalisesti';

  @override
  String get errorNoConnection => 'Ei internet-yhteyttä';

  @override
  String get errorLocationUnavailable => 'Sijainti ei saatavilla';

  @override
  String get errorLoadingData => 'Säätietoja ei voitu ladata';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String get offline => 'OFFLINE';

  @override
  String forecastHours(int hours) {
    return '$hours tunnin ennuste';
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
  String get locationSourceManual => 'Manuaalinen';

  @override
  String get daylight => 'Päivänvalo';

  @override
  String weatherDataBy(String provider) {
    return 'Säätiedot: $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Päivänvalo laskettu';

  @override
  String get sourceCode => 'Lähdekoodi GitHubissa (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Päivitys epäonnistui - näytetään välimuistissa olevat tiedot';

  @override
  String get loadingWeather => 'Ladataan säätä...';

  @override
  String get unableToLoadWeather => 'Säätä ei voida ladata';

  @override
  String get unknownLocation => 'Tuntematon';

  @override
  String get locationServicesOff =>
      'Sijainti on pois päältä. Ota käyttöön laitteen asetuksista.';

  @override
  String get locationPermissionDenied =>
      'Sijaintilupa evätty. Ota käyttöön sovelluksen asetuksista.';

  @override
  String get widgetBackgroundRestricted =>
      'Widget ei voi päivittyä taustalla. Salli taustakäyttö sovelluksen asetuksista.';

  @override
  String get searchConnectionError => 'Haku epäonnistui - tarkista yhteys';

  @override
  String get selectLocation => 'Valitse sijainti';

  @override
  String get chooseCity => 'Valitse kaupunkisi';

  @override
  String get locationUnavailable => 'Sijaintisi ei ole saatavilla';

  @override
  String get useMyLocation => 'Käytä sijaintiani';

  @override
  String get searchCityHint => 'Hae kaupunkia...';

  @override
  String get noCitiesFound => 'Kaupunkeja ei löytynyt';

  @override
  String get clearSearch => 'Tyhjennä haku';

  @override
  String get hourlyChartLabel => '48 tunnin sääennustekaavio';

  @override
  String get weeklyChartLabel => '7 päivän sääennustekaavio';

  @override
  String get theme => 'Teema';

  @override
  String get themeSystem => 'Järjestelmän oletus';

  @override
  String get themeLight => 'Vaalea';

  @override
  String get themeDark => 'Tumma';

  @override
  String get colorScheme => 'Värimaailma';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Terminen';

  @override
  String get colorSchemeHighContrast => 'Suuri kontrasti';

  @override
  String get deviceLocation => 'Laitteen sijainti';

  @override
  String get recentLocations => 'Viimeisimmät';

  @override
  String get addWidgetPrompt => 'Lisää ennuste aloitusnäytölle';

  @override
  String get addWidgetHourly => '48 tuntia';

  @override
  String get addWidgetWeekly => '7 päivää';

  @override
  String get addWidgetManual =>
      'Kosketa pitkään tyhjää kohtaa aloitusnäytöllä, napauta Widgetit ja valitse Meteograph.';
}
