// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => '気温';

  @override
  String get precipitation => '降水量';

  @override
  String get cloudCover => '雲量';

  @override
  String get now => '現在';

  @override
  String updatedAt(String time) {
    return '$timeに更新';
  }

  @override
  String minutesAgo(int count) {
    return '$count分前';
  }

  @override
  String get justNow => 'たった今';

  @override
  String get refresh => '更新';

  @override
  String get settings => '設定';

  @override
  String get location => '場所';

  @override
  String get currentLocation => '現在地';

  @override
  String get setManually => '手動で設定';

  @override
  String get errorNoConnection => 'インターネット接続がありません';

  @override
  String get errorLocationUnavailable => '位置情報を取得できません';

  @override
  String get errorLoadingData => '天気データを読み込めませんでした';

  @override
  String get retry => '再試行';

  @override
  String get offline => 'オフライン';

  @override
  String forecastHours(int hours) {
    return '$hours時間予報';
  }

  @override
  String maxPrecipitation(String amount) {
    return '最大 $amount';
  }

  @override
  String maxDaylight(int percent) {
    return '最大 $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount mm/時';
  }

  @override
  String get locationSourceManual => '手動';

  @override
  String get daylight => '日光';

  @override
  String weatherDataBy(String provider) {
    return '$providerの気象データ (CC BY 4.0)';
  }

  @override
  String get daylightDerived => '日光は計算値';

  @override
  String get sourceCode => 'GitHubのソースコード (BSL 1.1)';

  @override
  String get offlineRefreshError => '更新できません - キャッシュデータを表示中';

  @override
  String get loadingWeather => '天気を読み込み中...';

  @override
  String get unableToLoadWeather => '天気を読み込めません';

  @override
  String get unknownLocation => '不明';

  @override
  String get locationServicesOff => '位置情報がオフになっています。設定で有効にしてください。';

  @override
  String get locationPermissionDenied => '位置情報の権限が拒否されました。アプリの設定で有効にしてください。';

  @override
  String get widgetBackgroundRestricted =>
      'ウィジェットをバックグラウンドで更新できません。アプリの設定でバックグラウンドでの使用を許可してください。';

  @override
  String get searchConnectionError => '検索できません - 接続を確認してください';

  @override
  String get selectLocation => '場所を選択';

  @override
  String get chooseCity => '都市を選択してください';

  @override
  String get locationUnavailable => '現在地を取得できません';

  @override
  String get useMyLocation => '現在地を使用';

  @override
  String get searchCityHint => '都市を検索...';

  @override
  String get noCitiesFound => '都市が見つかりません';

  @override
  String get clearSearch => '検索をクリア';

  @override
  String get hourlyChartLabel => '48時間の天気予報チャート';

  @override
  String get weeklyChartLabel => '7日間の天気予報チャート';

  @override
  String get theme => 'テーマ';

  @override
  String get themeSystem => 'システムのデフォルト';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get colorScheme => 'カラースキーム';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'サーマル';

  @override
  String get colorSchemeHighContrast => 'ハイコントラスト';

  @override
  String get deviceLocation => 'デバイスの位置情報';

  @override
  String get recentLocations => '最近';

  @override
  String get addWidgetPrompt => '天気予報をホーム画面に追加';

  @override
  String get addWidgetHourly => '48時間';

  @override
  String get addWidgetWeekly => '7日間';

  @override
  String get addWidgetManual =>
      'ホーム画面の空いている場所を長押しし、「ウィジェット」をタップして Meteograph を選んでください。';
}
