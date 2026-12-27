// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Belarusian (`be`).
class AppLocalizationsBe extends AppLocalizations {
  AppLocalizationsBe([String locale = 'be']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Тэмпература';

  @override
  String get precipitation => 'Ападкі';

  @override
  String get cloudCover => 'Воблачнасць';

  @override
  String get now => 'Зараз';

  @override
  String updatedAt(String time) {
    return 'Абноўлена $time';
  }

  @override
  String minutesAgo(int count) {
    return '$count хв таму';
  }

  @override
  String get justNow => 'Толькі што';

  @override
  String get refresh => 'Абнавіць';

  @override
  String get settings => 'Налады';

  @override
  String get location => 'Месцазнаходжанне';

  @override
  String get currentLocation => 'Бягучае месцазнаходжанне';

  @override
  String get setManually => 'Задаць уручную';

  @override
  String get errorNoConnection => 'Няма злучэння з інтэрнэтам';

  @override
  String get errorLocationUnavailable => 'Месцазнаходжанне недаступнае';

  @override
  String get errorLoadingData => 'Не ўдалося загрузіць даныя надвор\'я';

  @override
  String get retry => 'Паўтарыць';

  @override
  String get offline => 'АФЛАЙН';

  @override
  String forecastHours(int hours) {
    return 'Прагноз на $hours гадзін';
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
    return '$amount мм/гадз';
  }

  @override
  String get locationSourceManual => 'Уручную';

  @override
  String get daylight => 'Дзённае святло';

  @override
  String weatherDataBy(String provider) {
    return 'Даныя надвор\'я ад $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Дзённае святло разлічана';

  @override
  String get sourceCode => 'Зыходны код на GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Немагчыма абнавіць - паказваюцца кэшаваныя даныя';

  @override
  String get loadingWeather => 'Загрузка надвор\'я...';

  @override
  String get unableToLoadWeather => 'Немагчыма загрузіць надвор\'е';

  @override
  String get unknownLocation => 'Невядома';

  @override
  String get locationServicesOff =>
      'Месцазнаходжанне выключана. Уключыце ў наладах прылады.';

  @override
  String get locationPermissionDenied =>
      'Дазвол на месцазнаходжанне адхілены. Уключыце ў наладах праграмы.';

  @override
  String get widgetBackgroundRestricted =>
      'Віджэт не можа абнаўляцца ў фоне. Дазвольце фонавае выкарыстанне ў наладах праграмы.';

  @override
  String get searchConnectionError => 'Немагчыма шукаць - праверце падключэнне';

  @override
  String get selectLocation => 'Выбраць месца';

  @override
  String get chooseCity => 'Выберыце свой горад';

  @override
  String get locationUnavailable => 'Ваша месцазнаходжанне недаступнае';

  @override
  String get useMyLocation => 'Выкарыстаць маё месцазнаходжанне';

  @override
  String get searchCityHint => 'Пошук горада...';

  @override
  String get noCitiesFound => 'Гарады не знойдзены';

  @override
  String get clearSearch => 'Ачысціць пошук';

  @override
  String get hourlyChartLabel => 'Графік прагнозу надвор\'я на 48 гадзін';

  @override
  String get weeklyChartLabel => 'Графік прагнозу надвор\'я на 7 дзён';

  @override
  String get theme => 'Тэма';

  @override
  String get themeSystem => 'Сістэмная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Цёмная';

  @override
  String get colorScheme => 'Каляровая схема';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Тэрмальная';

  @override
  String get colorSchemeHighContrast => 'Высокая кантраснасць';

  @override
  String get deviceLocation => 'Месцазнаходжанне прылады';

  @override
  String get recentLocations => 'Нядаўнія';

  @override
  String get addWidgetPrompt => 'Дадайце прагноз на галоўны экран';

  @override
  String get addWidgetHourly => '48 гадзін';

  @override
  String get addWidgetWeekly => '7 дзён';

  @override
  String get addWidgetManual =>
      'Націсніце і ўтрымлівайце пустое месца на галоўным экране, выберыце «Віджэты», потым Meteograph.';
}
