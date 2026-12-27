// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Javanese (`jv`).
class AppLocalizationsJv extends AppLocalizations {
  AppLocalizationsJv([String locale = 'jv']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Suhu';

  @override
  String get precipitation => 'Udan';

  @override
  String get cloudCover => 'Mendhung';

  @override
  String get now => 'Saiki';

  @override
  String updatedAt(String time) {
    return 'Dianyari $time';
  }

  @override
  String minutesAgo(int count) {
    return '$count menit kepungkur';
  }

  @override
  String get justNow => 'Lagi wae';

  @override
  String get refresh => 'Anyari';

  @override
  String get settings => 'Setelan';

  @override
  String get location => 'Lokasi';

  @override
  String get currentLocation => 'Lokasi saiki';

  @override
  String get setManually => 'Atur manual';

  @override
  String get errorNoConnection => 'Ora ana sambungan internet';

  @override
  String get errorLocationUnavailable => 'Lokasi ora kasedhiya';

  @override
  String get errorLoadingData => 'Ora bisa ngemot data cuaca';

  @override
  String get retry => 'Coba maneh';

  @override
  String get offline => 'OFFLINE';

  @override
  String forecastHours(int hours) {
    return 'Ramalan $hours jam';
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
    return '$amount mm/jam';
  }

  @override
  String get locationSourceManual => 'Manual';

  @override
  String get daylight => 'Cahya awan';

  @override
  String weatherDataBy(String provider) {
    return 'Data cuaca saka $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Cahya awan dietung';

  @override
  String get sourceCode => 'Kode sumber ing GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Ora bisa nganyari - nuduhake data sing disimpen';

  @override
  String get loadingWeather => 'Ngunggah cuaca...';

  @override
  String get unableToLoadWeather => 'Ora bisa ngunggah cuaca';

  @override
  String get unknownLocation => 'Ora dingerteni';

  @override
  String get locationServicesOff =>
      'Lokasi dipateni. Aktifake ing setelan piranti.';

  @override
  String get locationPermissionDenied =>
      'Ijin lokasi ditolak. Aktifake ing setelan aplikasi.';

  @override
  String get widgetBackgroundRestricted =>
      'Widget ora bisa nganyari ing latar mburi. Idinake panggunaan latar mburi ing setelan aplikasi.';

  @override
  String get searchConnectionError => 'Ora bisa nggoleki - priksa sambungan';

  @override
  String get selectLocation => 'Pilih lokasi';

  @override
  String get chooseCity => 'Pilih kutha sampeyan';

  @override
  String get locationUnavailable => 'Lokasi sampeyan ora kasedhiya';

  @override
  String get useMyLocation => 'Gunakake lokasiku';

  @override
  String get searchCityHint => 'Goleki kutha...';

  @override
  String get noCitiesFound => 'Ora ana kutha sing ditemokake';

  @override
  String get clearSearch => 'Busak panggolekan';

  @override
  String get hourlyChartLabel => 'Bagan ramalan cuaca 48 jam';

  @override
  String get weeklyChartLabel => 'Bagan ramalan cuaca 7 dina';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Gawan sistem';

  @override
  String get themeLight => 'Padhang';

  @override
  String get themeDark => 'Peteng';

  @override
  String get colorScheme => 'Skema warna';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Termal';

  @override
  String get colorSchemeHighContrast => 'Kontras dhuwur';

  @override
  String get deviceLocation => 'Lokasi piranti';

  @override
  String get recentLocations => 'Paling anyar';

  @override
  String get addWidgetPrompt => 'Tambahake prakiraan menyang layar ngarep';

  @override
  String get addWidgetHourly => '48 jam';

  @override
  String get addWidgetWeekly => '7 dina';

  @override
  String get addWidgetManual =>
      'Demek lan tahan papan kosong ing layar ngarep, tutul Widget, banjur pilih Meteograph.';
}
