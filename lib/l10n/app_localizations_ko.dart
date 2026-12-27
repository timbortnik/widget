// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => '기온';

  @override
  String get precipitation => '강수량';

  @override
  String get cloudCover => '구름량';

  @override
  String get now => '현재';

  @override
  String updatedAt(String time) {
    return '$time 업데이트';
  }

  @override
  String minutesAgo(int count) {
    return '$count분 전';
  }

  @override
  String get justNow => '방금';

  @override
  String get refresh => '새로고침';

  @override
  String get settings => '설정';

  @override
  String get location => '위치';

  @override
  String get currentLocation => '현재 위치';

  @override
  String get setManually => '수동 설정';

  @override
  String get errorNoConnection => '인터넷 연결 없음';

  @override
  String get errorLocationUnavailable => '위치를 사용할 수 없음';

  @override
  String get errorLoadingData => '날씨 데이터를 불러올 수 없습니다';

  @override
  String get retry => '다시 시도';

  @override
  String get offline => '오프라인';

  @override
  String forecastHours(int hours) {
    return '$hours시간 예보';
  }

  @override
  String maxPrecipitation(String amount) {
    return '최대 $amount';
  }

  @override
  String maxDaylight(int percent) {
    return '최대 $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount mm/시';
  }

  @override
  String get locationSourceManual => '수동';

  @override
  String get daylight => '일광';

  @override
  String weatherDataBy(String provider) {
    return '$provider 날씨 데이터 (CC BY 4.0)';
  }

  @override
  String get daylightDerived => '일광 계산값';

  @override
  String get sourceCode => 'GitHub의 소스 코드 (BSL 1.1)';

  @override
  String get offlineRefreshError => '새로고침 불가 - 캐시된 데이터 표시 중';

  @override
  String get loadingWeather => '날씨 로딩 중...';

  @override
  String get unableToLoadWeather => '날씨를 불러올 수 없음';

  @override
  String get unknownLocation => '알 수 없음';

  @override
  String get locationServicesOff => '위치가 꺼져 있습니다. 기기 설정에서 활성화하세요.';

  @override
  String get locationPermissionDenied => '위치 권한이 거부되었습니다. 앱 설정에서 활성화하세요.';

  @override
  String get widgetBackgroundRestricted =>
      '위젯을 백그라운드에서 업데이트할 수 없습니다. 앱 설정에서 백그라운드 사용을 허용하세요.';

  @override
  String get searchConnectionError => '검색 불가 - 연결을 확인하세요';

  @override
  String get selectLocation => '위치 선택';

  @override
  String get chooseCity => '도시를 선택하세요';

  @override
  String get locationUnavailable => '현재 위치를 확인할 수 없습니다';

  @override
  String get useMyLocation => '내 위치 사용';

  @override
  String get searchCityHint => '도시 검색...';

  @override
  String get noCitiesFound => '도시를 찾을 수 없습니다';

  @override
  String get clearSearch => '검색 지우기';

  @override
  String get hourlyChartLabel => '48시간 일기 예보 차트';

  @override
  String get weeklyChartLabel => '7일 일기 예보 차트';

  @override
  String get theme => '테마';

  @override
  String get themeSystem => '시스템 기본값';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get colorScheme => '색상 구성';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => '서멀';

  @override
  String get colorSchemeHighContrast => '고대비';

  @override
  String get deviceLocation => '기기 위치';

  @override
  String get recentLocations => '최근';

  @override
  String get addWidgetPrompt => '홈 화면에 일기예보 추가';

  @override
  String get addWidgetHourly => '48시간';

  @override
  String get addWidgetWeekly => '7일';

  @override
  String get addWidgetManual =>
      '홈 화면의 빈 곳을 길게 누르고 위젯을 탭한 다음 Meteograph를 선택하세요.';
}
