// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'درجة الحرارة';

  @override
  String get precipitation => 'هطول الأمطار';

  @override
  String get cloudCover => 'الغطاء السحابي';

  @override
  String get now => 'الآن';

  @override
  String updatedAt(String time) {
    return 'تم التحديث $time';
  }

  @override
  String minutesAgo(int count) {
    return 'منذ $count دقيقة';
  }

  @override
  String get justNow => 'الآن';

  @override
  String get refresh => 'تحديث';

  @override
  String get settings => 'الإعدادات';

  @override
  String get location => 'الموقع';

  @override
  String get currentLocation => 'الموقع الحالي';

  @override
  String get setManually => 'تعيين يدوياً';

  @override
  String get errorNoConnection => 'لا يوجد اتصال بالإنترنت';

  @override
  String get errorLocationUnavailable => 'الموقع غير متاح';

  @override
  String get errorLoadingData => 'تعذر تحميل بيانات الطقس';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get offline => 'غير متصل';

  @override
  String forecastHours(int hours) {
    return 'توقعات $hours ساعة';
  }

  @override
  String maxPrecipitation(String amount) {
    return 'الحد الأقصى $amount';
  }

  @override
  String maxDaylight(int percent) {
    return 'الحد الأقصى $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount مم/ساعة';
  }

  @override
  String get locationSourceManual => 'يدوي';

  @override
  String get daylight => 'ضوء النهار';

  @override
  String weatherDataBy(String provider) {
    return 'بيانات الطقس من $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'ضوء النهار محسوب';

  @override
  String get sourceCode => 'الشفرة المصدرية على GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'تعذر التحديث - يتم عرض البيانات المخزنة مؤقتًا';

  @override
  String get loadingWeather => 'جارٍ تحميل الطقس...';

  @override
  String get unableToLoadWeather => 'تعذر تحميل الطقس';

  @override
  String get unknownLocation => 'غير معروف';

  @override
  String get locationServicesOff =>
      'الموقع متوقف. قم بتمكينه في إعدادات الجهاز.';

  @override
  String get locationPermissionDenied =>
      'تم رفض إذن الموقع. قم بتمكينه في إعدادات التطبيق.';

  @override
  String get widgetBackgroundRestricted =>
      'لا يمكن للتطبيق المصغّر التحديث في الخلفية. اسمح بالاستخدام في الخلفية في إعدادات التطبيق.';

  @override
  String get searchConnectionError => 'تعذر البحث - تحقق من اتصالك';

  @override
  String get selectLocation => 'اختر الموقع';

  @override
  String get chooseCity => 'اختر مدينتك';

  @override
  String get locationUnavailable => 'موقعك غير متاح';

  @override
  String get useMyLocation => 'استخدام موقعي';

  @override
  String get searchCityHint => 'ابحث عن مدينة...';

  @override
  String get noCitiesFound => 'لم يتم العثور على مدن';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get hourlyChartLabel => 'مخطط توقعات الطقس لمدة 48 ساعة';

  @override
  String get weeklyChartLabel => 'مخطط توقعات الطقس لمدة 7 أيام';

  @override
  String get theme => 'المظهر';

  @override
  String get themeSystem => 'افتراضي النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get colorScheme => 'نظام الألوان';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'حراري';

  @override
  String get colorSchemeHighContrast => 'تباين عالٍ';

  @override
  String get deviceLocation => 'موقع الجهاز';

  @override
  String get recentLocations => 'الأخيرة';

  @override
  String get addWidgetPrompt => 'أضف التوقعات إلى شاشتك الرئيسية';

  @override
  String get addWidgetHourly => '48 ساعة';

  @override
  String get addWidgetWeekly => '7 أيام';

  @override
  String get addWidgetManual =>
      'المس مع الاستمرار مساحة فارغة على الشاشة الرئيسية، ثم انقر على التطبيقات المصغّرة واختر Meteograph.';
}
