package org.bortnik.meteogram

import android.content.Context
import android.content.SharedPreferences
import android.util.Log
import org.json.JSONArray
import org.json.JSONObject
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.ConnectException
import java.net.HttpURLConnection
import java.net.URL
import java.net.UnknownHostException
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Locale
import java.util.TimeZone
/**
 * Native weather fetcher for Open-Meteo API.
 * All methods are synchronous — call from a background thread only.
 */
object WeatherFetcher {
    private const val TAG = "WeatherFetcher"
    private const val BASE_URL = "https://api.open-meteo.com/v1/forecast"
    private const val TIMEOUT_MS = 10_000
    // Fetch enough past data for the weekly chart's proportional past window;
    // the 48h chart slices a smaller window around "now".
    private val PAST_HOURS = WeatherConstants.WEEKLY_PAST_HOURS
    private const val FORECAST_DAYS = 7

    /** The error when the server can't be reached at all. Dart shows a translated message for it. */
    private const val NO_CONNECTION = "NO_CONNECTION"

    /**
     * Outcome of a single fetch: [success] plus, on failure, a short [error]
     * reason (e.g. "HTTP 429", [NO_CONNECTION]) for the UI's error
     * screen. Returned per call — no shared mutable state, so concurrent fetches
     * (in-app + background worker/alarm) can't clobber each other's reason.
     */
    data class FetchResult(val success: Boolean, val error: String? = null)

    /** Where a forecast is for, with the name and source ("gps"/"manual") the app shows. */
    data class Place(val latitude: Float, val longitude: Float, val city: String?, val source: String?) {
        /** Whether both have the same coordinates; the name may differ or be unknown. */
        fun isSameSpot(other: Place?): Boolean =
            latitude == other?.latitude && longitude == other.longitude
    }

    private fun prefs(context: Context): SharedPreferences =
        context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)

    private fun forecastPlace(prefs: SharedPreferences): Place? {
        val latitude = prefs.getFloat("cached_latitude", 0f)
        val longitude = prefs.getFloat("cached_longitude", 0f)
        if (latitude == 0f && longitude == 0f) return null
        return Place(
            latitude, longitude,
            prefs.getString("cached_city_name", null), prefs.getString("cached_location_source", null)
        )
    }

    private fun requestedPlace(prefs: SharedPreferences): Place? {
        // Installs updated from 1.3.9 or older have only the forecast's place until the app is opened
        if (!prefs.contains("requested_latitude")) return forecastPlace(prefs)
        return Place(
            prefs.getFloat("requested_latitude", 0f), prefs.getFloat("requested_longitude", 0f),
            prefs.getString("requested_city_name", null), prefs.getString("requested_location_source", null)
        )
    }

    /** Remember the place the user wants, for background updates, even if loading its forecast fails. */
    internal fun requestPlace(context: Context, place: Place) {
        prefs(context).edit()
            .putFloat("requested_latitude", place.latitude)
            .putFloat("requested_longitude", place.longitude)
            .putString("requested_city_name", place.city)
            .putString("requested_location_source", place.source)
            .apply()
    }

    /** Whether the saved forecast is for another place than the user wants. */
    fun isForecastForOtherPlace(context: Context): Boolean {
        val prefs = prefs(context)
        return requestedPlace(prefs)?.isSameSpot(forecastPlace(prefs)) == false
    }

    /**
     * Fetch the forecast for the place the user wants and redraw the widgets.
     * Call from background thread only.
     */
    fun fetchAndUpdateSync(context: Context) {
        val place = requestedPlace(prefs(context))
        if (place == null) {
            Log.w(TAG, "No location available")
            return
        }
        if (fetchWeatherSync(context, place).success) {
            WidgetUtils.rerenderAllWidgetsNative(context)
        }
    }

    /**
     * Fetch the forecast for a [place] the app asks for. If that fails and the saved
     * forecast is for another place, try again as soon as there is a connection.
     * Call from background thread only.
     */
    fun fetchRequestedSync(context: Context, place: Place): FetchResult {
        requestPlace(context, place)
        val result = fetchWeatherSync(context, place)
        if (!result.success && isForecastForOtherPlace(context)) {
            WeatherUpdateWorker.enqueueRetry(context)
        }
        return result
    }

    private fun fetchWeatherSync(context: Context, place: Place): FetchResult {
        Log.d(TAG, "Fetching weather for ${place.latitude}, ${place.longitude}")

        val (jsonResponse, fetchError) = fetchFromApi(place.latitude.toDouble(), place.longitude.toDouble())
        if (jsonResponse == null) {
            Log.e(TAG, "Failed to fetch weather from API")
            return FetchResult(false, fetchError ?: "Failed to fetch weather from API")
        }

        // Transform API response to cached format (matching Dart's toJson())
        val cachedJson = transformApiResponse(jsonResponse)
        if (cachedJson == null) {
            Log.e(TAG, "Failed to transform API response")
            return FetchResult(false, "Failed to parse weather data")
        }

        saveForecast(context, place, cachedJson)
        return FetchResult(true)
    }

    /**
     * Save a forecast together with its place, so that they always match. Dropped if
     * the user has chosen another place while it was loading.
     */
    internal fun saveForecast(context: Context, place: Place, cachedJson: JSONObject) {
        val prefs = prefs(context)
        if (requestedPlace(prefs)?.isSameSpot(place) == false) {
            Log.d(TAG, "Another place was chosen meanwhile, dropping this forecast")
            return
        }

        // Extract current temperature using same logic as Dart's getNowIndex()
        val currentTemp = extractCurrentTemperature(cachedJson)

        // Values read by Dart must be stored as strings
        prefs.edit()
            .putString("cached_weather", cachedJson.toString())
            .putFloat("cached_latitude", place.latitude)
            .putFloat("cached_longitude", place.longitude)
            .putString("cached_city_name", place.city)
            .putString("cached_location_source", place.source)
            .putString(WidgetUtils.KEY_LAST_WEATHER_UPDATE, System.currentTimeMillis().toString())
            .apply {
                if (currentTemp != null) {
                    putString("current_temperature_celsius", currentTemp.toString())
                }
            }
            .apply()

        Log.d(TAG, "Weather data cached successfully, current temp: $currentTemp°C")
    }

    /**
     * Extract current temperature from cached JSON using Dart-compatible getNowIndex logic.
     * Rounds to nearest hour (at :30 boundary) to find the current hour's temperature.
     */
    private fun extractCurrentTemperature(cachedJson: JSONObject): Double? {
        return try {
            val hourly = cachedJson.getJSONObject("hourly")
            val times = hourly.getJSONArray("time")
            val temperatures = hourly.getJSONArray("temperature_2m")

            // Get current time rounded to nearest hour (same logic as Dart's getNowIndex)
            val calendar = Calendar.getInstance(TimeZone.getTimeZone("UTC"))
            val minute = calendar.get(Calendar.MINUTE)
            if (minute >= 30) {
                calendar.add(Calendar.HOUR_OF_DAY, 1)
            }
            calendar.set(Calendar.MINUTE, 0)
            calendar.set(Calendar.SECOND, 0)
            calendar.set(Calendar.MILLISECOND, 0)
            val roundedHourMs = calendar.timeInMillis

            // Find matching hour in the data
            for (i in 0 until times.length()) {
                val timeStr = times.getString(i)
                val timeMs = parseIso8601ToMillis(timeStr)
                // Compare just the hour (within same hour window)
                if (kotlin.math.abs(timeMs - roundedHourMs) < 30 * 60 * 1000) {
                    return temperatures.getDouble(i)
                }
            }

            // Fallback: use PAST_HOURS index (6)
            if (temperatures.length() > PAST_HOURS) {
                temperatures.getDouble(PAST_HOURS)
            } else if (temperatures.length() > 0) {
                temperatures.getDouble(0)
            } else {
                null
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error extracting current temperature", e)
            null
        }
    }

    /**
     * Parse ISO 8601 timestamp to milliseconds.
     */
    private fun parseIso8601ToMillis(str: String): Long {
        var normalized = str.removeSuffix("Z")
        val dotIndex = normalized.lastIndexOf('.')
        if (dotIndex > 0 && normalized.length - dotIndex > 4) {
            normalized = normalized.substring(0, dotIndex + 4)
        }

        val formats = listOf(
            "yyyy-MM-dd'T'HH:mm:ss.SSS",
            "yyyy-MM-dd'T'HH:mm:ss",
            "yyyy-MM-dd'T'HH:mm"
        )

        for (pattern in formats) {
            try {
                val format = SimpleDateFormat(pattern, Locale.US)
                format.timeZone = TimeZone.getTimeZone("UTC")
                return format.parse(normalized)?.time ?: continue
            } catch (e: Exception) {
                // Try next format
            }
        }
        return 0L
    }

    /**
     * Fetch weather data from Open-Meteo API.
     * Certificate pinning not implemented - acceptable for public weather data with no auth.
     * @return (JSON response, null) on success, or (null, error reason) on failure.
     */
    private fun fetchFromApi(latitude: Double, longitude: Double): Pair<JSONObject?, String?> {
        val url = URL(buildUrl(latitude, longitude))
        var connection: HttpURLConnection? = null

        return try {
            connection = url.openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.connectTimeout = TIMEOUT_MS
            connection.readTimeout = TIMEOUT_MS

            val responseCode = connection.responseCode
            if (responseCode != HttpURLConnection.HTTP_OK) {
                Log.e(TAG, "API returned $responseCode")
                return null to "HTTP $responseCode"
            }

            val reader = BufferedReader(InputStreamReader(connection.inputStream))
            val response = StringBuilder()
            var line: String?
            while (reader.readLine().also { line = it } != null) {
                response.append(line)
            }
            reader.close()

            JSONObject(response.toString()) to null
        } catch (e: UnknownHostException) {
            Log.w(TAG, "No connection", e)
            null to NO_CONNECTION
        } catch (e: ConnectException) {
            Log.w(TAG, "No connection", e)
            null to NO_CONNECTION
        } catch (e: Exception) {
            Log.e(TAG, "Network error", e)
            null to (e.javaClass.simpleName + (e.message?.let { ": $it" } ?: ""))
        } finally {
            connection?.disconnect()
        }
    }

    private fun buildUrl(latitude: Double, longitude: Double): String {
        return "$BASE_URL?" +
                "latitude=$latitude" +
                "&longitude=$longitude" +
                "&hourly=temperature_2m,precipitation,cloud_cover,snowfall" +
                "&timezone=UTC" +
                "&past_hours=$PAST_HOURS" +
                "&forecast_days=$FORECAST_DAYS"
    }

    /**
     * Transform Open-Meteo API response to cached format (matching Dart's WeatherData.toJson()).
     * Main difference: API times don't have Z suffix, we need to add it and add fetchedAt.
     */
    private fun transformApiResponse(apiJson: JSONObject): JSONObject? {
        return try {
            val hourly = apiJson.getJSONObject("hourly")
            val times = hourly.getJSONArray("time")

            // Convert times to ISO 8601 with Z suffix
            val normalizedTimes = JSONArray()
            for (i in 0 until times.length()) {
                val time = times.getString(i)
                // API returns "2023-01-01T00:00", we need "2023-01-01T00:00:00.000Z"
                val normalized = normalizeTimestamp(time)
                normalizedTimes.put(normalized)
            }

            // Create cached format
            val cachedHourly = JSONObject().apply {
                put("time", normalizedTimes)
                put("temperature_2m", hourly.getJSONArray("temperature_2m"))
                put("precipitation", hourly.getJSONArray("precipitation"))
                put("cloud_cover", hourly.getJSONArray("cloud_cover"))
                // Lets the chart tell snow from rain; optional so a response
                // without it still caches.
                hourly.optJSONArray("snowfall")?.let { put("snowfall", it) }
            }

            JSONObject().apply {
                put("timezone", apiJson.optString("timezone", "UTC"))
                put("latitude", apiJson.getDouble("latitude"))
                put("longitude", apiJson.getDouble("longitude"))
                put("fetchedAt", formatIso8601(System.currentTimeMillis()))
                put("hourly", cachedHourly)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error transforming API response", e)
            null
        }
    }

    /**
     * Normalize API timestamp to ISO 8601 format with milliseconds and Z suffix.
     * "2023-01-01T00:00" -> "2023-01-01T00:00:00.000Z"
     */
    private fun normalizeTimestamp(apiTime: String): String {
        // Handle various formats the API might return
        return when {
            apiTime.endsWith("Z") -> apiTime
            apiTime.contains(".") -> "${apiTime}Z"
            apiTime.length == 16 -> "${apiTime}:00.000Z" // "2023-01-01T00:00"
            apiTime.length == 19 -> "${apiTime}.000Z"    // "2023-01-01T00:00:00"
            else -> "${apiTime}Z"
        }
    }

    /**
     * Format timestamp as ISO 8601 with milliseconds.
     */
    private fun formatIso8601(millis: Long): String {
        val format = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US)
        format.timeZone = TimeZone.getTimeZone("UTC")
        return format.format(millis)
    }
}
