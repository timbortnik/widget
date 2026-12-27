// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Teplota';

  @override
  String get precipitation => 'Srážky';

  @override
  String get cloudCover => 'Oblačnost';

  @override
  String get now => 'Nyní';

  @override
  String updatedAt(String time) {
    return 'Aktualizováno $time';
  }

  @override
  String minutesAgo(int count) {
    return 'před $count min';
  }

  @override
  String get justNow => 'Právě teď';

  @override
  String get refresh => 'Obnovit';

  @override
  String get settings => 'Nastavení';

  @override
  String get location => 'Poloha';

  @override
  String get currentLocation => 'Aktuální poloha';

  @override
  String get setManually => 'Nastavit ručně';

  @override
  String get errorNoConnection => 'Žádné připojení k internetu';

  @override
  String get errorLocationUnavailable => 'Poloha není dostupná';

  @override
  String get errorLoadingData => 'Nelze načíst data o počasí';

  @override
  String get retry => 'Zkusit znovu';

  @override
  String get offline => 'OFFLINE';

  @override
  String forecastHours(int hours) {
    return 'Předpověď na $hours hod';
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
  String get locationSourceManual => 'Ručně';

  @override
  String get daylight => 'Denní světlo';

  @override
  String weatherDataBy(String provider) {
    return 'Data o počasí od $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Denní světlo vypočteno';

  @override
  String get sourceCode => 'Zdrojový kód na GitHubu (BSL 1.1)';

  @override
  String get offlineRefreshError => 'Nelze obnovit - zobrazují se uložená data';

  @override
  String get loadingWeather => 'Načítání počasí...';

  @override
  String get unableToLoadWeather => 'Nelze načíst počasí';

  @override
  String get unknownLocation => 'Neznámé';

  @override
  String get locationServicesOff =>
      'Poloha je vypnutá. Povolte v nastavení zařízení.';

  @override
  String get locationPermissionDenied =>
      'Oprávnění k poloze zamítnuto. Povolte v nastavení aplikace.';

  @override
  String get widgetBackgroundRestricted =>
      'Widget se nemůže aktualizovat na pozadí. Povolte využití na pozadí v nastavení aplikace.';

  @override
  String get searchConnectionError =>
      'Nelze vyhledávat - zkontrolujte připojení';

  @override
  String get selectLocation => 'Vyberte umístění';

  @override
  String get chooseCity => 'Vyberte své město';

  @override
  String get locationUnavailable => 'Vaše poloha není dostupná';

  @override
  String get useMyLocation => 'Použít moji polohu';

  @override
  String get searchCityHint => 'Hledat město...';

  @override
  String get noCitiesFound => 'Nenalezena žádná města';

  @override
  String get clearSearch => 'Vymazat hledání';

  @override
  String get hourlyChartLabel => 'Graf předpovědi počasí na 48 hodin';

  @override
  String get weeklyChartLabel => 'Graf předpovědi počasí na 7 dní';

  @override
  String get theme => 'Motiv';

  @override
  String get themeSystem => 'Výchozí nastavení systému';

  @override
  String get themeLight => 'Světlý';

  @override
  String get themeDark => 'Tmavý';

  @override
  String get colorScheme => 'Barevné schéma';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Termální';

  @override
  String get colorSchemeHighContrast => 'Vysoký kontrast';

  @override
  String get deviceLocation => 'Poloha zařízení';

  @override
  String get recentLocations => 'Nedávné';

  @override
  String get addWidgetPrompt => 'Přidejte si předpověď na plochu';

  @override
  String get addWidgetHourly => '48 hodin';

  @override
  String get addWidgetWeekly => '7 dní';

  @override
  String get addWidgetManual =>
      'Podržte prst na prázdném místě plochy, klepněte na Widgety a vyberte Meteograph.';
}
