// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Meteograph';

  @override
  String get temperature => 'Temperatura';

  @override
  String get precipitation => 'Precipitação';

  @override
  String get cloudCover => 'Cobertura de nuvens';

  @override
  String get now => 'Agora';

  @override
  String updatedAt(String time) {
    return 'Atualizado $time';
  }

  @override
  String minutesAgo(int count) {
    return 'há $count min';
  }

  @override
  String get justNow => 'Agora mesmo';

  @override
  String get refresh => 'Atualizar';

  @override
  String get settings => 'Configurações';

  @override
  String get location => 'Localização';

  @override
  String get currentLocation => 'Localização atual';

  @override
  String get setManually => 'Definir manualmente';

  @override
  String get errorNoConnection => 'Sem conexão com a internet';

  @override
  String get errorLocationUnavailable => 'Localização indisponível';

  @override
  String get errorLoadingData =>
      'Não foi possível carregar dados meteorológicos';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get offline => 'OFFLINE';

  @override
  String forecastHours(int hours) {
    return 'Previsão de $hours horas';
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
  String get daylight => 'Luz do dia';

  @override
  String weatherDataBy(String provider) {
    return 'Dados meteorológicos de $provider (CC BY 4.0)';
  }

  @override
  String get daylightDerived => 'Luz do dia calculada';

  @override
  String get sourceCode => 'Código-fonte no GitHub (BSL 1.1)';

  @override
  String get offlineRefreshError =>
      'Não foi possível atualizar - mostrando dados em cache';

  @override
  String get loadingWeather => 'Carregando clima...';

  @override
  String get unableToLoadWeather => 'Não foi possível carregar o clima';

  @override
  String get unknownLocation => 'Desconhecido';

  @override
  String get locationServicesOff =>
      'A localização está desativada. Ative nas configurações do dispositivo.';

  @override
  String get locationPermissionDenied =>
      'Permissão de localização negada. Ative nas configurações do app.';

  @override
  String get widgetBackgroundRestricted =>
      'O widget não pode ser atualizado em segundo plano. Permita o uso em segundo plano nas configurações do app.';

  @override
  String get searchConnectionError =>
      'Não foi possível pesquisar - verifique sua conexão';

  @override
  String get selectLocation => 'Selecionar local';

  @override
  String get chooseCity => 'Escolha sua cidade';

  @override
  String get locationUnavailable => 'Sua localização não está disponível';

  @override
  String get useMyLocation => 'Usar minha localização';

  @override
  String get searchCityHint => 'Pesquisar cidade...';

  @override
  String get noCitiesFound => 'Nenhuma cidade encontrada';

  @override
  String get clearSearch => 'Limpar pesquisa';

  @override
  String get hourlyChartLabel => 'Gráfico de previsão do tempo de 48 horas';

  @override
  String get weeklyChartLabel => 'Gráfico de previsão do tempo de 7 dias';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Padrão do sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get colorScheme => 'Esquema de cores';

  @override
  String get colorSchemeMaterialYou => 'Material You';

  @override
  String get colorSchemeThermal => 'Térmico';

  @override
  String get colorSchemeHighContrast => 'Alto contraste';

  @override
  String get deviceLocation => 'Localização do dispositivo';

  @override
  String get recentLocations => 'Recentes';

  @override
  String get addWidgetPrompt => 'Adicione a previsão à tela inicial';

  @override
  String get addWidgetHourly => '48 horas';

  @override
  String get addWidgetWeekly => '7 dias';

  @override
  String get addWidgetManual =>
      'Toque e mantenha pressionado um espaço vazio da tela inicial, toque em Widgets e escolha Meteograph.';
}
