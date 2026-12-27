// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'তাপমাত্রা';

  @override
  String get precipitation => 'বৃষ্টিপাত';

  @override
  String get cloudCover => 'মেঘাচ্ছন্নতা';

  @override
  String get now => 'এখন';

  @override
  String updatedAt(String time) {
    return '$time আপডেট হয়েছে';
  }

  @override
  String minutesAgo(int count) {
    return '$count মিনিট আগে';
  }

  @override
  String get justNow => 'এইমাত্র';

  @override
  String get refresh => 'রিফ্রেশ';

  @override
  String get settings => 'সেটিংস';

  @override
  String get location => 'অবস্থান';

  @override
  String get currentLocation => 'বর্তমান অবস্থান';

  @override
  String get setManually => 'ম্যানুয়ালি সেট করুন';

  @override
  String get errorNoConnection => 'ইন্টারনেট সংযোগ নেই';

  @override
  String get errorLocationUnavailable => 'অবস্থান পাওয়া যায়নি';

  @override
  String get errorLoadingData => 'আবহাওয়ার ডেটা লোড করা যায়নি';

  @override
  String get retry => 'পুনরায় চেষ্টা';

  @override
  String get offline => 'অফলাইন';

  @override
  String forecastHours(int hours) {
    return '$hours ঘণ্টার পূর্বাভাস';
  }

  @override
  String maxPrecipitation(String amount) {
    return 'সর্বোচ্চ $amount';
  }

  @override
  String maxDaylight(int percent) {
    return 'সর্বোচ্চ $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount মিমি/ঘণ্টা';
  }

  @override
  String get locationSourceManual => 'ম্যানুয়াল';

  @override
  String get daylight => 'দিনের আলো';

  @override
  String weatherDataBy(String provider) {
    return '$provider থেকে আবহাওয়া ডেটা (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'দিনের আলো গণনাকৃত';

  @override
  String get sourceCode => 'GitHub এ সোর্স কোড (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'রিফ্রেশ করা যাচ্ছে না - ক্যাশ করা ডেটা দেখানো হচ্ছে';

  @override
  String get loadingWeather => 'আবহাওয়া লোড হচ্ছে...';

  @override
  String get unableToLoadWeather => 'আবহাওয়া লোড করা যাচ্ছে না';

  @override
  String get unknownLocation => 'অজানা';

  @override
  String get locationServicesOff =>
      'অবস্থান বন্ধ আছে। ডিভাইস সেটিংসে সক্ষম করুন।';

  @override
  String get locationPermissionDenied =>
      'অবস্থানের অনুমতি অস্বীকৃত। অ্যাপ সেটিংসে সক্ষম করুন।';

  @override
  String get widgetBackgroundRestricted =>
      'উইজেট ব্যাকগ্রাউন্ডে আপডেট হতে পারে না। অ্যাপ সেটিংসে ব্যাকগ্রাউন্ড ব্যবহারের অনুমতি দিন।';

  @override
  String get searchConnectionError =>
      'অনুসন্ধান করা যাচ্ছে না - আপনার সংযোগ পরীক্ষা করুন';

  @override
  String get selectLocation => 'অবস্থান নির্বাচন করুন';

  @override
  String get chooseCity => 'আপনার শহর বেছে নিন';

  @override
  String get locationUnavailable => 'আপনার অবস্থান পাওয়া যাচ্ছে না';

  @override
  String get useMyLocation => 'আমার অবস্থান ব্যবহার করুন';

  @override
  String get searchCityHint => 'শহর খুঁজুন...';

  @override
  String get noCitiesFound => 'কোনো শহর পাওয়া যায়নি';

  @override
  String get clearSearch => 'অনুসন্ধান সাফ করুন';

  @override
  String get hourlyChartLabel => '48 ঘণ্টার আবহাওয়ার পূর্বাভাস চার্ট';

  @override
  String get weeklyChartLabel => '7 দিনের আবহাওয়ার পূর্বাভাস চার্ট';

  @override
  String get theme => 'থিম';

  @override
  String get themeSystem => 'সিস্টেম ডিফল্ট';

  @override
  String get themeLight => 'হালকা';

  @override
  String get themeDark => 'গাঢ়';

  @override
  String get colorScheme => 'রঙের স্কিম';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'থার্মাল';

  @override
  String get colorSchemeHighContrast => 'উচ্চ কনট্রাস্ট';

  @override
  String get deviceLocation => 'ডিভাইসের অবস্থান';

  @override
  String get recentLocations => 'সাম্প্রতিক';

  @override
  String get addWidgetPrompt => 'হোম স্ক্রিনে পূর্বাভাস যোগ করুন';

  @override
  String get addWidgetHourly => '৪৮ ঘণ্টা';

  @override
  String get addWidgetWeekly => '৭ দিন';

  @override
  String get addWidgetManual =>
      'হোম স্ক্রিনের ফাঁকা জায়গায় টাচ করে ধরে রাখুন, উইজেট-এ ট্যাপ করুন, তারপর Meteograph বেছে নিন।';
}
