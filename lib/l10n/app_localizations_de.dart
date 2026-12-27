// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Temperatur';

  @override
  String get precipitation => 'Niederschlag';

  @override
  String get cloudCover => 'Bewölkung';

  @override
  String get now => 'Jetzt';

  @override
  String updatedAt(String time) {
    return 'Aktualisiert $time';
  }

  @override
  String minutesAgo(int count) {
    return 'vor $count Min.';
  }

  @override
  String get justNow => 'Gerade eben';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get settings => 'Einstellungen';

  @override
  String get location => 'Standort';

  @override
  String get currentLocation => 'Aktueller Standort';

  @override
  String get setManually => 'Manuell festlegen';

  @override
  String get errorNoConnection => 'Keine Internetverbindung';

  @override
  String get errorLocationUnavailable => 'Standort nicht verfügbar';

  @override
  String get errorLoadingData => 'Wetterdaten konnten nicht geladen werden';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get offline => 'OFFLINE';

  @override
  String forecastHours(int hours) {
    return '$hours-Stunden-Vorhersage';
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
  String get locationSourceManual => 'Manuell';

  @override
  String get daylight => 'Tageslicht';

  @override
  String weatherDataBy(String provider) {
    return 'Wetterdaten von $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Tageslicht berechnet';

  @override
  String get sourceCode => 'Quellcode auf GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Aktualisierung fehlgeschlagen - zeige zwischengespeicherte Daten';

  @override
  String get loadingWeather => 'Wetter wird geladen...';

  @override
  String get unableToLoadWeather => 'Wetter konnte nicht geladen werden';

  @override
  String get unknownLocation => 'Unbekannt';

  @override
  String get locationServicesOff =>
      'Standort ist deaktiviert. In Geräteeinstellungen aktivieren.';

  @override
  String get locationPermissionDenied =>
      'Standortberechtigung verweigert. In App-Einstellungen aktivieren.';

  @override
  String get widgetBackgroundRestricted =>
      'Das Widget kann sich im Hintergrund nicht aktualisieren. Hintergrundnutzung in App-Einstellungen erlauben.';

  @override
  String get searchConnectionError =>
      'Suche fehlgeschlagen - Verbindung prüfen';

  @override
  String get selectLocation => 'Standort auswählen';

  @override
  String get chooseCity => 'Wähle deine Stadt';

  @override
  String get locationUnavailable => 'Dein Standort ist nicht verfügbar';

  @override
  String get useMyLocation => 'Meinen Standort verwenden';

  @override
  String get searchCityHint => 'Stadt suchen...';

  @override
  String get noCitiesFound => 'Keine Städte gefunden';

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get hourlyChartLabel => '48-Stunden-Wettervorhersage-Diagramm';

  @override
  String get weeklyChartLabel => '7-Tage-Wettervorhersage-Diagramm';

  @override
  String get theme => 'Design';

  @override
  String get themeSystem => 'Systemstandard';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get colorScheme => 'Farbschema';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Thermisch';

  @override
  String get colorSchemeHighContrast => 'Hoher Kontrast';

  @override
  String get deviceLocation => 'Gerätestandort';

  @override
  String get recentLocations => 'Zuletzt verwendet';

  @override
  String get addWidgetPrompt => 'Vorhersage zum Startbildschirm hinzufügen';

  @override
  String get addWidgetHourly => '48 Stunden';

  @override
  String get addWidgetWeekly => '7 Tage';

  @override
  String get addWidgetManual =>
      'Eine freie Stelle auf dem Startbildschirm gedrückt halten, auf „Widgets“ tippen und Meteograph auswählen.';
}
