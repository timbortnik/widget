// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => '温度';

  @override
  String get precipitation => '降水';

  @override
  String get cloudCover => '云量';

  @override
  String get now => '现在';

  @override
  String updatedAt(String time) {
    return '更新于 $time';
  }

  @override
  String minutesAgo(int count) {
    return '$count 分钟前';
  }

  @override
  String get justNow => '刚刚';

  @override
  String get refresh => '刷新';

  @override
  String get settings => '设置';

  @override
  String get location => '位置';

  @override
  String get currentLocation => '当前位置';

  @override
  String get setManually => '手动设置';

  @override
  String get errorNoConnection => '无网络连接';

  @override
  String get errorLocationUnavailable => '无法获取位置';

  @override
  String get errorLoadingData => '无法加载天气数据';

  @override
  String get retry => '重试';

  @override
  String get offline => '离线';

  @override
  String forecastHours(int hours) {
    return '$hours小时预报';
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
    return '$amount 毫米/小时';
  }

  @override
  String get locationSourceManual => '手动';

  @override
  String get daylight => '日光';

  @override
  String weatherDataBy(String provider) {
    return '天气数据由 $provider 提供 (CC BY 4.0)';
  }

  @override
  String get daylightDerived => '日光为计算值';

  @override
  String get sourceCode => 'GitHub 上的源代码 (BSL 1.1)';

  @override
  String get offlineRefreshError => '无法刷新 - 显示缓存数据';

  @override
  String get loadingWeather => '加载天气中...';

  @override
  String get unableToLoadWeather => '无法加载天气';

  @override
  String get unknownLocation => '未知';

  @override
  String get locationServicesOff => '位置信息已关闭。请在设备设置中启用。';

  @override
  String get locationPermissionDenied => '位置权限被拒绝。请在应用设置中启用。';

  @override
  String get widgetBackgroundRestricted => '小部件无法在后台更新。请在应用设置中允许后台使用。';

  @override
  String get searchConnectionError => '无法搜索 - 请检查您的连接';

  @override
  String get selectLocation => '选择位置';

  @override
  String get chooseCity => '选择您的城市';

  @override
  String get locationUnavailable => '无法获取您的位置';

  @override
  String get useMyLocation => '使用我的位置';

  @override
  String get searchCityHint => '搜索城市...';

  @override
  String get noCitiesFound => '未找到城市';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get hourlyChartLabel => '48小时天气预报图表';

  @override
  String get weeklyChartLabel => '7天天气预报图表';

  @override
  String get theme => '主题';

  @override
  String get themeSystem => '系统默认';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get colorScheme => '配色方案';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => '温感';

  @override
  String get colorSchemeHighContrast => '高对比度';

  @override
  String get deviceLocation => '设备位置';

  @override
  String get recentLocations => '最近';

  @override
  String get addWidgetPrompt => '将天气预报添加到主屏幕';

  @override
  String get addWidgetHourly => '48 小时';

  @override
  String get addWidgetWeekly => '7 天';

  @override
  String get addWidgetManual => '长按主屏幕空白处，点按“小部件”，然后选择 Meteograph。';
}
