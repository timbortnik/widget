// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Температура';

  @override
  String get precipitation => 'Валежи';

  @override
  String get cloudCover => 'Облачност';

  @override
  String get now => 'Сега';

  @override
  String updatedAt(String time) {
    return 'Обновено $time';
  }

  @override
  String minutesAgo(int count) {
    return 'преди $count мин';
  }

  @override
  String get justNow => 'Току-що';

  @override
  String get refresh => 'Обнови';

  @override
  String get settings => 'Настройки';

  @override
  String get location => 'Местоположение';

  @override
  String get currentLocation => 'Текущо местоположение';

  @override
  String get setManually => 'Задай ръчно';

  @override
  String get errorNoConnection => 'Няма интернет връзка';

  @override
  String get errorLocationUnavailable => 'Местоположението не е налично';

  @override
  String get errorLoadingData => 'Неуспешно зареждане на метео данни';

  @override
  String get retry => 'Опитай отново';

  @override
  String get offline => 'ОФЛАЙН';

  @override
  String forecastHours(int hours) {
    return 'Прогноза за $hours часа';
  }

  @override
  String maxPrecipitation(String amount) {
    return 'Макс $amount';
  }

  @override
  String maxDaylight(int percent) {
    return 'Макс $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount мм/ч';
  }

  @override
  String get locationSourceManual => 'Ръчно';

  @override
  String get daylight => 'Дневна светлина';

  @override
  String weatherDataBy(String provider) {
    return 'Метео данни от $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Дневна светлина изчислена';

  @override
  String get sourceCode => 'Изходен код в GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Неуспешно обновяване - показват се кеширани данни';

  @override
  String get loadingWeather => 'Зареждане на времето...';

  @override
  String get unableToLoadWeather => 'Неуспешно зареждане на времето';

  @override
  String get unknownLocation => 'Неизвестно';

  @override
  String get locationServicesOff =>
      'Местоположението е изключено. Активирайте в настройките.';

  @override
  String get locationPermissionDenied =>
      'Достъпът до местоположението е отказан. Активирайте в настройките на приложението.';

  @override
  String get widgetBackgroundRestricted =>
      'Приспособлението не може да се обновява във фонов режим. Разрешете използването във фонов режим в настройките на приложението.';

  @override
  String get searchConnectionError => 'Неуспешно търсене - проверете връзката';

  @override
  String get selectLocation => 'Изберете местоположение';

  @override
  String get chooseCity => 'Изберете своя град';

  @override
  String get locationUnavailable => 'Местоположението ви не е налично';

  @override
  String get useMyLocation => 'Използване на местоположението ми';

  @override
  String get searchCityHint => 'Търсене на град...';

  @override
  String get noCitiesFound => 'Няма намерени градове';

  @override
  String get clearSearch => 'Изчистване на търсенето';

  @override
  String get hourlyChartLabel => 'Графика на прогнозата за времето за 48 часа';

  @override
  String get weeklyChartLabel => 'Графика на прогнозата за времето за 7 дни';

  @override
  String get theme => 'Тема';

  @override
  String get themeSystem => 'Системна';

  @override
  String get themeLight => 'Светла';

  @override
  String get themeDark => 'Тъмна';

  @override
  String get colorScheme => 'Цветова схема';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Термална';

  @override
  String get colorSchemeHighContrast => 'Висок контраст';

  @override
  String get deviceLocation => 'Местоположение на устройството';

  @override
  String get recentLocations => 'Последни';

  @override
  String get addWidgetPrompt => 'Добавете прогнозата на началния екран';

  @override
  String get addWidgetHourly => '48 часа';

  @override
  String get addWidgetWeekly => '7 дни';

  @override
  String get addWidgetManual =>
      'Докоснете и задръжте празно място на началния екран, изберете „Приспособления“, след това Meteograph.';
}
