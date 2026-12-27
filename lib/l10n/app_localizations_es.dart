// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Temperatura';

  @override
  String get precipitation => 'Precipitación';

  @override
  String get cloudCover => 'Nubosidad';

  @override
  String get now => 'Ahora';

  @override
  String updatedAt(String time) {
    return 'Actualizado $time';
  }

  @override
  String minutesAgo(int count) {
    return 'hace $count min';
  }

  @override
  String get justNow => 'Ahora mismo';

  @override
  String get refresh => 'Actualizar';

  @override
  String get settings => 'Ajustes';

  @override
  String get location => 'Ubicación';

  @override
  String get currentLocation => 'Ubicación actual';

  @override
  String get setManually => 'Establecer manualmente';

  @override
  String get errorNoConnection => 'Sin conexión a internet';

  @override
  String get errorLocationUnavailable => 'Ubicación no disponible';

  @override
  String get errorLoadingData => 'No se pudieron cargar los datos del tiempo';

  @override
  String get retry => 'Reintentar';

  @override
  String get offline => 'SIN CONEXIÓN';

  @override
  String forecastHours(int hours) {
    return 'Pronóstico de $hours horas';
  }

  @override
  String maxPrecipitation(String amount) {
    return 'Máx $amount';
  }

  @override
  String maxDaylight(int percent) {
    return 'Máx $percent%';
  }

  @override
  String precipitationRate(String amount) {
    return '$amount mm/h';
  }

  @override
  String get locationSourceManual => 'Manual';

  @override
  String get daylight => 'Luz diurna';

  @override
  String weatherDataBy(String provider) {
    return 'Datos meteorológicos de $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Luz diurna calculada';

  @override
  String get sourceCode => 'Código fuente en GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'No se puede actualizar - mostrando datos en caché';

  @override
  String get loadingWeather => 'Cargando clima...';

  @override
  String get unableToLoadWeather => 'No se puede cargar el clima';

  @override
  String get unknownLocation => 'Desconocido';

  @override
  String get locationServicesOff =>
      'La ubicación está desactivada. Habilitar en ajustes del dispositivo.';

  @override
  String get locationPermissionDenied =>
      'Permiso de ubicación denegado. Habilitar en ajustes de la aplicación.';

  @override
  String get widgetBackgroundRestricted =>
      'El widget no puede actualizarse en segundo plano. Permitir el uso en segundo plano en ajustes de la aplicación.';

  @override
  String get searchConnectionError =>
      'No se puede buscar - verifica tu conexión';

  @override
  String get selectLocation => 'Seleccionar ubicación';

  @override
  String get chooseCity => 'Elige tu ciudad';

  @override
  String get locationUnavailable => 'Tu ubicación no está disponible';

  @override
  String get useMyLocation => 'Usar mi ubicación';

  @override
  String get searchCityHint => 'Buscar ciudad...';

  @override
  String get noCitiesFound => 'No se encontraron ciudades';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get hourlyChartLabel =>
      'Gráfico de previsión meteorológica de 48 horas';

  @override
  String get weeklyChartLabel => 'Gráfico de previsión meteorológica de 7 días';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Predeterminado del sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get colorScheme => 'Esquema de color';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Térmico';

  @override
  String get colorSchemeHighContrast => 'Alto contraste';

  @override
  String get deviceLocation => 'Ubicación del dispositivo';

  @override
  String get recentLocations => 'Recientes';

  @override
  String get addWidgetPrompt => 'Añade el pronóstico a tu pantalla de inicio';

  @override
  String get addWidgetHourly => '48 horas';

  @override
  String get addWidgetWeekly => '7 días';

  @override
  String get addWidgetManual =>
      'Mantén pulsado un espacio vacío de la pantalla de inicio, toca Widgets y elige Meteograph.';
}
