// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Temperatura';

  @override
  String get precipitation => 'Precipitazioni';

  @override
  String get cloudCover => 'Copertura nuvolosa';

  @override
  String get now => 'Ora';

  @override
  String updatedAt(String time) {
    return 'Aggiornato $time';
  }

  @override
  String minutesAgo(int count) {
    return '$count min fa';
  }

  @override
  String get justNow => 'Proprio ora';

  @override
  String get refresh => 'Aggiorna';

  @override
  String get settings => 'Impostazioni';

  @override
  String get location => 'Posizione';

  @override
  String get currentLocation => 'Posizione attuale';

  @override
  String get setManually => 'Imposta manualmente';

  @override
  String get errorNoConnection => 'Nessuna connessione internet';

  @override
  String get errorLocationUnavailable => 'Posizione non disponibile';

  @override
  String get errorLoadingData => 'Impossibile caricare i dati meteo';

  @override
  String get retry => 'Riprova';

  @override
  String get offline => 'OFFLINE';

  @override
  String forecastHours(int hours) {
    return 'Previsioni $hours ore';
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
  String get locationSourceManual => 'Manuale';

  @override
  String get daylight => 'Luce diurna';

  @override
  String weatherDataBy(String provider) {
    return 'Dati meteo da $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Luce diurna calcolata';

  @override
  String get sourceCode => 'Codice sorgente su GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Impossibile aggiornare - mostro dati memorizzati';

  @override
  String get loadingWeather => 'Caricamento meteo...';

  @override
  String get unableToLoadWeather => 'Impossibile caricare il meteo';

  @override
  String get unknownLocation => 'Sconosciuto';

  @override
  String get locationServicesOff =>
      'La posizione è disattivata. Attivare nelle impostazioni.';

  @override
  String get locationPermissionDenied =>
      'Permesso di posizione negato. Attivare nelle impostazioni dell\'app.';

  @override
  String get widgetBackgroundRestricted =>
      'Il widget non può aggiornarsi in background. Consentire l\'utilizzo in background nelle impostazioni dell\'app.';

  @override
  String get searchConnectionError =>
      'Impossibile cercare - controlla la connessione';

  @override
  String get selectLocation => 'Seleziona posizione';

  @override
  String get chooseCity => 'Scegli la tua città';

  @override
  String get locationUnavailable => 'La tua posizione non è disponibile';

  @override
  String get useMyLocation => 'Usa la mia posizione';

  @override
  String get searchCityHint => 'Cerca città...';

  @override
  String get noCitiesFound => 'Nessuna città trovata';

  @override
  String get clearSearch => 'Cancella ricerca';

  @override
  String get hourlyChartLabel => 'Grafico delle previsioni meteo a 48 ore';

  @override
  String get weeklyChartLabel => 'Grafico delle previsioni meteo a 7 giorni';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Predefinito di sistema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get colorScheme => 'Combinazione colori';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Termico';

  @override
  String get colorSchemeHighContrast => 'Contrasto elevato';

  @override
  String get deviceLocation => 'Posizione del dispositivo';

  @override
  String get recentLocations => 'Recenti';

  @override
  String get addWidgetPrompt => 'Aggiungi le previsioni alla schermata Home';

  @override
  String get addWidgetHourly => '48 ore';

  @override
  String get addWidgetWeekly => '7 giorni';

  @override
  String get addWidgetManual =>
      'Tocca e tieni premuto uno spazio vuoto nella schermata Home, tocca Widget e scegli Meteograph.';
}
