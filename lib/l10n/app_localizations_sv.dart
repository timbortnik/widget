// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Temperatur';

  @override
  String get precipitation => 'Nederbörd';

  @override
  String get cloudCover => 'Molnighet';

  @override
  String get now => 'Nu';

  @override
  String updatedAt(String time) {
    return 'Uppdaterad $time';
  }

  @override
  String minutesAgo(int count) {
    return '$count min sedan';
  }

  @override
  String get justNow => 'Just nu';

  @override
  String get refresh => 'Uppdatera';

  @override
  String get settings => 'Inställningar';

  @override
  String get location => 'Plats';

  @override
  String get currentLocation => 'Nuvarande plats';

  @override
  String get setManually => 'Ange manuellt';

  @override
  String get errorNoConnection => 'Ingen internetanslutning';

  @override
  String get errorLocationUnavailable => 'Plats otillgänglig';

  @override
  String get errorLoadingData => 'Kunde inte ladda väderdata';

  @override
  String get retry => 'Försök igen';

  @override
  String get offline => 'OFFLINE';

  @override
  String forecastHours(int hours) {
    return '$hours-timmarsprognos';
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
    return '$amount mm/tim';
  }

  @override
  String get locationSourceManual => 'Manuell';

  @override
  String get daylight => 'Dagsljus';

  @override
  String weatherDataBy(String provider) {
    return 'Väderdata från $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Dagsljus beräknat';

  @override
  String get sourceCode => 'Källkod på GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError => 'Kan inte uppdatera - visar cachad data';

  @override
  String get loadingWeather => 'Laddar väder...';

  @override
  String get unableToLoadWeather => 'Kan inte ladda väder';

  @override
  String get unknownLocation => 'Okänd';

  @override
  String get locationServicesOff =>
      'Plats är avstängd. Aktivera i enhetsinställningar.';

  @override
  String get locationPermissionDenied =>
      'Platsbehörighet nekad. Aktivera i appinställningar.';

  @override
  String get widgetBackgroundRestricted =>
      'Widgeten kan inte uppdateras i bakgrunden. Tillåt bakgrundsanvändning i appinställningar.';

  @override
  String get searchConnectionError =>
      'Kan inte söka - kontrollera anslutningen';

  @override
  String get selectLocation => 'Välj plats';

  @override
  String get chooseCity => 'Välj din stad';

  @override
  String get locationUnavailable => 'Din plats är inte tillgänglig';

  @override
  String get useMyLocation => 'Använd min plats';

  @override
  String get searchCityHint => 'Sök stad...';

  @override
  String get noCitiesFound => 'Inga städer hittades';

  @override
  String get clearSearch => 'Rensa sökning';

  @override
  String get hourlyChartLabel => '48-timmars väderprognosdiagram';

  @override
  String get weeklyChartLabel => '7-dagars väderprognosdiagram';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Systemstandard';

  @override
  String get themeLight => 'Ljust';

  @override
  String get themeDark => 'Mörkt';

  @override
  String get colorScheme => 'Färgschema';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Termisk';

  @override
  String get colorSchemeHighContrast => 'Hög kontrast';

  @override
  String get deviceLocation => 'Enhetens plats';

  @override
  String get recentLocations => 'Senaste';

  @override
  String get addWidgetPrompt => 'Lägg till prognosen på startskärmen';

  @override
  String get addWidgetHourly => '48 timmar';

  @override
  String get addWidgetWeekly => '7 dagar';

  @override
  String get addWidgetManual =>
      'Tryck länge på en tom yta på startskärmen, tryck på Widgetar och välj Meteograph.';
}
