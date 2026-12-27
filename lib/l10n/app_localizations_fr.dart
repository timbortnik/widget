// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Température';

  @override
  String get precipitation => 'Précipitations';

  @override
  String get cloudCover => 'Couverture nuageuse';

  @override
  String get now => 'Maintenant';

  @override
  String updatedAt(String time) {
    return 'Mis à jour $time';
  }

  @override
  String minutesAgo(int count) {
    return 'il y a $count min';
  }

  @override
  String get justNow => 'À l\'instant';

  @override
  String get refresh => 'Actualiser';

  @override
  String get settings => 'Paramètres';

  @override
  String get location => 'Emplacement';

  @override
  String get currentLocation => 'Position actuelle';

  @override
  String get setManually => 'Définir manuellement';

  @override
  String get errorNoConnection => 'Pas de connexion internet';

  @override
  String get errorLocationUnavailable => 'Position non disponible';

  @override
  String get errorLoadingData => 'Impossible de charger les données météo';

  @override
  String get retry => 'Réessayer';

  @override
  String get offline => 'HORS LIGNE';

  @override
  String forecastHours(int hours) {
    return 'Prévisions ${hours}h';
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
  String get locationSourceManual => 'Manuel';

  @override
  String get daylight => 'Lumière du jour';

  @override
  String weatherDataBy(String provider) {
    return 'Données météo de $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Lumière du jour calculée';

  @override
  String get sourceCode => 'Code source sur GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Impossible d\'actualiser - affichage des données en cache';

  @override
  String get loadingWeather => 'Chargement de la météo...';

  @override
  String get unableToLoadWeather => 'Impossible de charger la météo';

  @override
  String get unknownLocation => 'Inconnu';

  @override
  String get locationServicesOff =>
      'La localisation est désactivée. Activer dans les paramètres.';

  @override
  String get locationPermissionDenied =>
      'Autorisation de localisation refusée. Activer dans les paramètres de l\'application.';

  @override
  String get widgetBackgroundRestricted =>
      'Le widget ne peut pas se mettre à jour en arrière-plan. Autoriser l\'utilisation en arrière-plan dans les paramètres de l\'application.';

  @override
  String get searchConnectionError =>
      'Recherche impossible - vérifiez votre connexion';

  @override
  String get selectLocation => 'Sélectionner un lieu';

  @override
  String get chooseCity => 'Choisissez votre ville';

  @override
  String get locationUnavailable => 'Votre position n\'est pas disponible';

  @override
  String get useMyLocation => 'Utiliser ma position';

  @override
  String get searchCityHint => 'Rechercher une ville...';

  @override
  String get noCitiesFound => 'Aucune ville trouvée';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get hourlyChartLabel => 'Graphique des prévisions météo sur 48 heures';

  @override
  String get weeklyChartLabel => 'Graphique des prévisions météo sur 7 jours';

  @override
  String get theme => 'Thème';

  @override
  String get themeSystem => 'Système par défaut';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get colorScheme => 'Palette de couleurs';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Thermique';

  @override
  String get colorSchemeHighContrast => 'Contraste élevé';

  @override
  String get deviceLocation => 'Position de l\'appareil';

  @override
  String get recentLocations => 'Récents';

  @override
  String get addWidgetPrompt =>
      'Ajoutez les prévisions à votre écran d\'accueil';

  @override
  String get addWidgetHourly => '48 heures';

  @override
  String get addWidgetWeekly => '7 jours';

  @override
  String get addWidgetManual =>
      'Appuyez de manière prolongée sur un espace vide de l\'écran d\'accueil, touchez Widgets, puis choisissez Meteograph.';
}
