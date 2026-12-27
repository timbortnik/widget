// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Temperatură';

  @override
  String get precipitation => 'Precipitații';

  @override
  String get cloudCover => 'Acoperire noroasă';

  @override
  String get now => 'Acum';

  @override
  String updatedAt(String time) {
    return 'Actualizat $time';
  }

  @override
  String minutesAgo(int count) {
    return 'acum $count min';
  }

  @override
  String get justNow => 'Chiar acum';

  @override
  String get refresh => 'Reîmprospătare';

  @override
  String get settings => 'Setări';

  @override
  String get location => 'Locație';

  @override
  String get currentLocation => 'Locația curentă';

  @override
  String get setManually => 'Setare manuală';

  @override
  String get errorNoConnection => 'Fără conexiune la internet';

  @override
  String get errorLocationUnavailable => 'Locație indisponibilă';

  @override
  String get errorLoadingData => 'Nu s-au putut încărca datele meteo';

  @override
  String get retry => 'Reîncearcă';

  @override
  String get offline => 'OFFLINE';

  @override
  String forecastHours(int hours) {
    return 'Prognoză $hours ore';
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
    return '$amount mm/h';
  }

  @override
  String get locationSourceManual => 'Manual';

  @override
  String get daylight => 'Lumina zilei';

  @override
  String weatherDataBy(String provider) {
    return 'Date meteo de la $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Lumina zilei calculată';

  @override
  String get sourceCode => 'Codul sursă pe GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Nu se poate reîmprospăta - se afișează date din cache';

  @override
  String get loadingWeather => 'Se încarcă vremea...';

  @override
  String get unableToLoadWeather => 'Nu se poate încărca vremea';

  @override
  String get unknownLocation => 'Necunoscut';

  @override
  String get locationServicesOff =>
      'Locația este dezactivată. Activați din setările dispozitivului.';

  @override
  String get locationPermissionDenied =>
      'Permisiunea de locație a fost refuzată. Activați din setările aplicației.';

  @override
  String get widgetBackgroundRestricted =>
      'Widgetul nu se poate actualiza în fundal. Permiteți utilizarea în fundal din setările aplicației.';

  @override
  String get searchConnectionError =>
      'Nu se poate căuta - verificați conexiunea';

  @override
  String get selectLocation => 'Selectați locația';

  @override
  String get chooseCity => 'Alegeți orașul dvs.';

  @override
  String get locationUnavailable => 'Locația dvs. nu este disponibilă';

  @override
  String get useMyLocation => 'Folosește locația mea';

  @override
  String get searchCityHint => 'Căutați oraș...';

  @override
  String get noCitiesFound => 'Nu s-au găsit orașe';

  @override
  String get clearSearch => 'Șterge căutarea';

  @override
  String get hourlyChartLabel => 'Grafic cu prognoza meteo pe 48 de ore';

  @override
  String get weeklyChartLabel => 'Grafic cu prognoza meteo pe 7 zile';

  @override
  String get theme => 'Temă';

  @override
  String get themeSystem => 'Prestabilit de sistem';

  @override
  String get themeLight => 'Luminoasă';

  @override
  String get themeDark => 'Întunecată';

  @override
  String get colorScheme => 'Schemă de culori';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Termic';

  @override
  String get colorSchemeHighContrast => 'Contrast ridicat';

  @override
  String get deviceLocation => 'Locația dispozitivului';

  @override
  String get recentLocations => 'Recente';

  @override
  String get addWidgetPrompt => 'Adăugați prognoza pe ecranul de pornire';

  @override
  String get addWidgetHourly => '48 de ore';

  @override
  String get addWidgetWeekly => '7 zile';

  @override
  String get addWidgetManual =>
      'Atingeți lung un spațiu liber de pe ecranul de pornire, atingeți Widgeturi, apoi alegeți Meteograph.';
}
