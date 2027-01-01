// Application-wide constants.

/// How long weather data remains valid before being considered stale.
const Duration kWeatherStalenessThreshold = Duration(minutes: 15);

/// How often the foreground app checks for stale data and hour boundaries.
const Duration kForegroundRefreshInterval = Duration(minutes: 1);

/// How soon the app tries again when a first forecast failed for lack of a connection.
const Duration kReconnectInterval = Duration(seconds: 5);
