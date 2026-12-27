// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Albanian (`sq`).
class AppLocalizationsSq extends AppLocalizations {
  AppLocalizationsSq([String locale = 'sq']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Temperatura';

  @override
  String get precipitation => 'Reshjet';

  @override
  String get cloudCover => 'Vranësira';

  @override
  String get now => 'Tani';

  @override
  String updatedAt(String time) {
    return 'Përditësuar $time';
  }

  @override
  String minutesAgo(int count) {
    return '$count min më parë';
  }

  @override
  String get justNow => 'Pikërisht tani';

  @override
  String get refresh => 'Rifresko';

  @override
  String get settings => 'Cilësimet';

  @override
  String get location => 'Vendndodhja';

  @override
  String get currentLocation => 'Vendndodhja aktuale';

  @override
  String get setManually => 'Cakto manualisht';

  @override
  String get errorNoConnection => 'Nuk ka lidhje interneti';

  @override
  String get errorLocationUnavailable => 'Vendndodhja e padisponueshme';

  @override
  String get errorLoadingData => 'Nuk mund të ngarkoheshin të dhënat e motit';

  @override
  String get retry => 'Provo përsëri';

  @override
  String get offline => 'OFFLINE';

  @override
  String forecastHours(int hours) {
    return 'Parashikim $hours orë';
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
    return '$amount mm/orë';
  }

  @override
  String get locationSourceManual => 'Manual';

  @override
  String get daylight => 'Drita e ditës';

  @override
  String weatherDataBy(String provider) {
    return 'Të dhënat e motit nga $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Drita e ditës e llogaritur';

  @override
  String get sourceCode => 'Kodi burimor në GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Nuk mund të rifreskoj - po shfaq të dhëna të ruajtura';

  @override
  String get loadingWeather => 'Duke ngarkuar motin...';

  @override
  String get unableToLoadWeather => 'Nuk mund të ngarkoj motin';

  @override
  String get unknownLocation => 'E panjohur';

  @override
  String get locationServicesOff =>
      'Vendndodhja është e çaktivizuar. Aktivizoni në cilësimet e pajisjes.';

  @override
  String get locationPermissionDenied =>
      'Leja për vendndodhjen u refuzua. Aktivizoni në cilësimet e aplikacionit.';

  @override
  String get widgetBackgroundRestricted =>
      'Miniaplikacioni nuk mund të përditësohet në sfond. Lejoni përdorimin në sfond në cilësimet e aplikacionit.';

  @override
  String get searchConnectionError =>
      'Nuk mund të kërkoj - kontrolloni lidhjen';

  @override
  String get selectLocation => 'Zgjidhni vendndodhjen';

  @override
  String get chooseCity => 'Zgjidhni qytetin tuaj';

  @override
  String get locationUnavailable => 'Vendndodhja juaj nuk është e disponueshme';

  @override
  String get useMyLocation => 'Përdor vendndodhjen time';

  @override
  String get searchCityHint => 'Kërko qytet...';

  @override
  String get noCitiesFound => 'Nuk u gjet asnjë qytet';

  @override
  String get clearSearch => 'Pastro kërkimin';

  @override
  String get hourlyChartLabel => 'Grafiku i parashikimit të motit për 48 orë';

  @override
  String get weeklyChartLabel => 'Grafiku i parashikimit të motit për 7 ditë';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Parazgjedhja e sistemit';

  @override
  String get themeLight => 'E çelët';

  @override
  String get themeDark => 'E errët';

  @override
  String get colorScheme => 'Skema e ngjyrave';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Termike';

  @override
  String get colorSchemeHighContrast => 'Kontrast i lartë';

  @override
  String get deviceLocation => 'Vendndodhja e pajisjes';

  @override
  String get recentLocations => 'Të fundit';

  @override
  String get addWidgetPrompt => 'Shtoni parashikimin në ekranin bazë';

  @override
  String get addWidgetHourly => '48 orë';

  @override
  String get addWidgetWeekly => '7 ditë';

  @override
  String get addWidgetManual =>
      'Prekni dhe mbani shtypur një vend bosh në ekranin bazë, trokitni te Miniaplikacionet dhe zgjidhni Meteograph.';
}
