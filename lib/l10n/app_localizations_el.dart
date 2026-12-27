// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Θερμοκρασία';

  @override
  String get precipitation => 'Βροχόπτωση';

  @override
  String get cloudCover => 'Νεφοκάλυψη';

  @override
  String get now => 'Τώρα';

  @override
  String updatedAt(String time) {
    return 'Ενημερώθηκε $time';
  }

  @override
  String minutesAgo(int count) {
    return '$count λεπτά πριν';
  }

  @override
  String get justNow => 'Μόλις τώρα';

  @override
  String get refresh => 'Ανανέωση';

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get location => 'Τοποθεσία';

  @override
  String get currentLocation => 'Τρέχουσα τοποθεσία';

  @override
  String get setManually => 'Χειροκίνητη ρύθμιση';

  @override
  String get errorNoConnection => 'Χωρίς σύνδεση στο διαδίκτυο';

  @override
  String get errorLocationUnavailable => 'Τοποθεσία μη διαθέσιμη';

  @override
  String get errorLoadingData => 'Αδυναμία φόρτωσης δεδομένων καιρού';

  @override
  String get retry => 'Επανάληψη';

  @override
  String get offline => 'ΕΚΤΟΣ ΣΥΝΔΕΣΗΣ';

  @override
  String forecastHours(int hours) {
    return 'Πρόβλεψη $hours ωρών';
  }

  @override
  String maxPrecipitation(String amount) {
    return 'Μέγ. $amount';
  }

  @override
  String maxDaylight(int percent) {
    return 'Μέγ. $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount mm/ώρα';
  }

  @override
  String get locationSourceManual => 'Χειροκίνητα';

  @override
  String get daylight => 'Φως ημέρας';

  @override
  String weatherDataBy(String provider) {
    return 'Δεδομένα καιρού από $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Φως ημέρας υπολογισμένο';

  @override
  String get sourceCode => 'Πηγαίος κώδικας στο GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Αδυναμία ανανέωσης - εμφανίζονται αποθηκευμένα δεδομένα';

  @override
  String get loadingWeather => 'Φόρτωση καιρού...';

  @override
  String get unableToLoadWeather => 'Αδυναμία φόρτωσης καιρού';

  @override
  String get unknownLocation => 'Άγνωστο';

  @override
  String get locationServicesOff =>
      'Η τοποθεσία είναι απενεργοποιημένη. Ενεργοποιήστε στις ρυθμίσεις.';

  @override
  String get locationPermissionDenied =>
      'Η άδεια τοποθεσίας απορρίφθηκε. Ενεργοποιήστε στις ρυθμίσεις της εφαρμογής.';

  @override
  String get widgetBackgroundRestricted =>
      'Το γραφικό στοιχείο δεν μπορεί να ενημερώνεται στο παρασκήνιο. Επιτρέψτε τη χρήση στο παρασκήνιο στις ρυθμίσεις της εφαρμογής.';

  @override
  String get searchConnectionError =>
      'Αδυναμία αναζήτησης - ελέγξτε τη σύνδεση';

  @override
  String get selectLocation => 'Επιλογή τοποθεσίας';

  @override
  String get chooseCity => 'Επιλέξτε την πόλη σας';

  @override
  String get locationUnavailable => 'Η τοποθεσία σας δεν είναι διαθέσιμη';

  @override
  String get useMyLocation => 'Χρήση της τοποθεσίας μου';

  @override
  String get searchCityHint => 'Αναζήτηση πόλης...';

  @override
  String get noCitiesFound => 'Δεν βρέθηκαν πόλεις';

  @override
  String get clearSearch => 'Εκκαθάριση αναζήτησης';

  @override
  String get hourlyChartLabel => 'Γράφημα πρόγνωσης καιρού 48 ωρών';

  @override
  String get weeklyChartLabel => 'Γράφημα πρόγνωσης καιρού 7 ημερών';

  @override
  String get theme => 'Θέμα';

  @override
  String get themeSystem => 'Προεπιλογή συστήματος';

  @override
  String get themeLight => 'Φωτεινό';

  @override
  String get themeDark => 'Σκούρο';

  @override
  String get colorScheme => 'Χρωματικός συνδυασμός';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Θερμικό';

  @override
  String get colorSchemeHighContrast => 'Υψηλή αντίθεση';

  @override
  String get deviceLocation => 'Τοποθεσία συσκευής';

  @override
  String get recentLocations => 'Πρόσφατα';

  @override
  String get addWidgetPrompt => 'Προσθέστε την πρόγνωση στην αρχική οθόνη';

  @override
  String get addWidgetHourly => '48 ώρες';

  @override
  String get addWidgetWeekly => '7 ημέρες';

  @override
  String get addWidgetManual =>
      'Πατήστε παρατεταμένα ένα κενό σημείο στην αρχική οθόνη, πατήστε «Γραφικά στοιχεία» και επιλέξτε Meteograph.';
}
