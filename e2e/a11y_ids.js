// Mirror of lib/a11y_ids.dart — these string values are the contract between
// the Flutter app (Semantics identifier -> Android resource-id) and these
// black-box tests. The test harness imports NO Flutter; keep this in sync by
// hand. Do not rename a value without updating lib/a11y_ids.dart.
module.exports = {
  // Home screen
  homeRetryButton: 'home_retry_button',
  homeChooseCityButton: 'home_choose_city_button',
  homeThemeButton: 'home_theme_button',
  homeLocationSelector: 'home_location_selector',
  homeOpenMeteoLink: 'home_open_meteo_link',
  homeGithubLink: 'home_github_link',
  homeBackgroundSettingsButton: 'home_background_settings_button',
  homeAddHourlyWidgetButton: 'home_add_hourly_widget_button',
  homeAddWeeklyWidgetButton: 'home_add_weekly_widget_button',
  // Charts are plain Flutter Image widgets, so a normal Semantics reaches them:
  // they carry both a resource-id (below) and a localized content-desc label.
  homeHourlyChart: 'home_hourly_chart',
  homeWeeklyChart: 'home_weekly_chart',

  // Location picker sheet
  locationSearchField: 'location_search_field',
  locationClearSearch: 'location_clear_search',
  locationGpsTile: 'location_gps_tile',
  locationResultTilePrefix: 'location_result_tile',
  locationRecentTilePrefix: 'location_recent_tile',

  // Theme picker sheet
  themeOptionSystem: 'theme_option_system',
  themeOptionLight: 'theme_option_light',
  themeOptionDark: 'theme_option_dark',

  // Colour scheme section of the theme picker sheet
  schemeOptionDefault: 'scheme_option_default',
  schemeOptionThermal: 'scheme_option_thermal',
  schemeOptionHighContrast: 'scheme_option_high_contrast',
};
