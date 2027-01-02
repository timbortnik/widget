package org.bortnik.meteogram

import android.app.ActivityManager
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.BroadcastReceiver
import android.content.ComponentName
import android.content.Context
import android.os.Build
import android.os.Bundle
import android.text.format.DateFormat
import android.util.Log
import android.util.SizeF
import android.view.View
import java.text.SimpleDateFormat
import java.util.Date
import java.util.concurrent.Executors
import kotlin.math.abs
import kotlin.math.sqrt

/**
 * Shared utility functions and constants for widget operations.
 * Centralizes common patterns to avoid code duplication.
 */
object WidgetUtils {
    private const val TAG = "WidgetUtils"
    private val executor = Executors.newSingleThreadExecutor()

    // Default fallback dimensions for chart rendering when SharedPreferences unavailable
    // Based on typical 4x4 grid widget at ~3x density: 300dp * 3 ≈ 900px
    const val DEFAULT_WIDTH_PX = 1000
    const val DEFAULT_HEIGHT_PX = 500

    // RemoteViews accepts at most this many sizes.
    private const val MAX_WIDGET_SIZES = 16

    // See withHeightTolerance.
    private const val HEIGHT_TOLERANCE = 0.95f

    // Staleness threshold for weather data (15 minutes)
    const val STALE_THRESHOLD_MS = 15 * 60 * 1000L

    // Age at which people are told the forecast is old. Long enough that a normal
    // night without updates doesn't make the widget look broken.
    const val OUTDATED_THRESHOLD_MS = 12 * 60 * 60 * 1000L

    // Up to this age a weekday names the day unambiguously; later the date is shown.
    private const val WEEKDAY_LABEL_MAX_MS = 6 * 24 * 60 * 60 * 1000L

    // SharedPreferences keys (contract between native and Flutter)
    const val PREFS_NAME = "HomeWidgetPreferences"
    const val KEY_WIDGET_WIDTH_PX = "widget_width_px"
    const val KEY_WIDGET_HEIGHT_PX = "widget_height_px"
    const val KEY_LAST_WEATHER_UPDATE = "last_weather_update"
    const val KEY_LAST_RENDER_TIME = "last_render_time"

    // In-app theme choice, mirrored from Dart so the widget matches the app.
    // Values: "system" | "light" | "dark" (absent == follow system).
    const val KEY_THEME_MODE = "theme_mode"

    // Chart colour scheme, mirrored from Dart so the widget matches the app.
    // Values: see ChartSchemes.ids (absent == Thermal).
    const val KEY_COLOR_SCHEME = "color_scheme"

    /** Whether a forecast downloaded at [fetchedAt] is old enough to tell people. */
    fun isOutdated(fetchedAt: Long): Boolean =
        System.currentTimeMillis() - fetchedAt >= OUTDATED_THRESHOLD_MS

    /** "Updated Sun 17:36" in the device language, or null while not [isOutdated]. */
    fun outdatedLabel(context: Context, fetchedAt: Long): String? =
        if (isOutdated(fetchedAt)) {
            context.getString(R.string.widget_updated, outdatedTime(context, fetchedAt))
        } else {
            null
        }

    /** "Sun 17:36", or "17 Dec" once the weekday could be last week's. */
    internal fun outdatedTime(context: Context, fetchedAt: Long): String {
        val locale = context.resources.configuration.locales[0]
        val skeleton = when {
            System.currentTimeMillis() - fetchedAt >= WEEKDAY_LABEL_MAX_MS -> "dMMM"
            DateFormat.is24HourFormat(context) -> "EEEHHmm"
            else -> "EEEhmm"
        }
        val pattern = DateFormat.getBestDateTimePattern(locale, skeleton)
        return SimpleDateFormat(pattern, locale).format(Date(fetchedAt))
    }

    /**
     * Map the user's in-app theme choice to (lightVisibility, darkVisibility)
     * for the widget's two chart ImageViews, or null to defer to the system
     * (the night-mode resource qualifiers baked into the layout).
     */
    fun chartVisibilityForThemeMode(mode: String?): Pair<Int, Int>? = when (mode) {
        "light" -> Pair(View.VISIBLE, View.GONE)
        "dark" -> Pair(View.GONE, View.VISIBLE)
        else -> null
    }

    // 30-minute boundary for "now" indicator updates
    private const val HALF_HOUR_MS = 30 * 60 * 1000L

    /**
     * All widget provider classes the app ships. rerenderAllWidgetsNative
     * iterates this list so every provider type receives an update broadcast.
     */
    private val WIDGET_PROVIDERS: List<Class<out AppWidgetProvider>> = listOf(
        MeteogramWidgetProvider::class.java,
        MeteogramWeeklyWidgetProvider::class.java
    )

    /**
     * Get widget dimensions from SharedPreferences with fallback defaults.
     * @return Pair of (width, height) in pixels
     */
    fun getWidgetDimensions(context: Context): Pair<Int, Int> {
        val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        var width = prefs.getInt(KEY_WIDGET_WIDTH_PX, 0)
        var height = prefs.getInt(KEY_WIDGET_HEIGHT_PX, 0)

        if (width <= 0) width = DEFAULT_WIDTH_PX
        if (height <= 0) height = DEFAULT_HEIGHT_PX

        return Pair(width, height)
    }

    /**
     * Clamp chart bitmap dimensions so the widget's RemoteViews stay within the
     * launcher's per-widget bitmap budget.
     *
     * AppWidgetService rejects an update whose total bitmap memory exceeds
     * `1.5 x screenArea x 4` bytes, throwing IllegalArgumentException from
     * `updateAppWidget()`. We set TWO bitmaps per update (light + dark charts
     * toggled by night-mode qualifiers), so the two together must fit — i.e.
     * each may use at most `0.75 x screenArea`. Stock launchers cap widget size
     * below this, but some third-party launchers (e.g. Smart Launcher) allow
     * resizing past it, which crashed the whole app process (the widget receiver
     * runs in-process, taking the app and widget down together).
     *
     * When the requested size would overflow the budget, scale both dimensions
     * down proportionally (preserving aspect ratio). The ImageView stretches the
     * bitmap to the view (FIT_XY), so a slightly lower-resolution raster of the
     * same SVG chart is visually indistinguishable — and far better than a crash.
     * A 0.6 (not 0.75) target leaves margin for the small placeholder/indicator
     * bitmaps and for the system measuring against the full display while
     * `displayMetrics` may report a smaller (decor-excluded) area.
     *
     * @return (width, height) in pixels, guaranteed to fit the budget.
     */
    fun clampChartDimensions(context: Context, widthPx: Int, heightPx: Int): Pair<Int, Int> =
        clampChartSizes(context, listOf(Pair(widthPx, heightPx))).first()

    /**
     * [clampChartDimensions] for a widget that carries one light and one dark chart
     * per size: all sizes together must fit the budget, so they shrink by the same
     * factor when they don't.
     */
    fun clampChartSizes(context: Context, sizes: List<Pair<Int, Int>>): List<Pair<Int, Int>> {
        if (sizes.any { (w, h) -> w <= 0 || h <= 0 }) return sizes

        val metrics = context.resources.displayMetrics
        val screenArea = metrics.widthPixels.toLong() * metrics.heightPixels.toLong()
        if (screenArea <= 0L) return sizes

        val maxBitmapArea = (screenArea * 0.6).toLong()
        val requestedArea = sizes.sumOf { (w, h) -> w.toLong() * h.toLong() }
        if (requestedArea <= maxBitmapArea) return sizes

        val scale = sqrt(maxBitmapArea.toDouble() / requestedArea.toDouble())
        val clamped = sizes.map { (w, h) ->
            Pair((w * scale).toInt().coerceAtLeast(1), (h * scale).toInt().coerceAtLeast(1))
        }
        Log.d(TAG, "Clamped chart sizes $sizes -> $clamped (screen area $screenArea, max bitmap area $maxBitmapArea)")
        return clamped
    }

    /**
     * Sizes in dp at which the launcher may show a widget, portrait first. Launchers
     * list them since Android 12 (a foldable has more than two); before that, and for
     * launchers that don't, portrait is min width x max height and landscape is
     * max width x min height. Empty when the launcher gave no size.
     */
    fun widgetSizes(options: Bundle): List<SizeF> {
        @Suppress("DEPRECATION") // The typed getter needs API 33.
        val listed = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            options.getParcelableArrayList<SizeF>(AppWidgetManager.OPTION_APPWIDGET_SIZES)
        } else {
            null
        }
        val fromLauncher = listed.orEmpty().filter { it.width > 0 && it.height > 0 }
        val sizes = fromLauncher.ifEmpty {
            fun dp(key: String) = options.getInt(key).toFloat()
            listOf(
                SizeF(dp(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH), dp(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT)),
                SizeF(dp(AppWidgetManager.OPTION_APPWIDGET_MAX_WIDTH), dp(AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT))
            ).filter { it.width > 0 && it.height > 0 }
        }
        return sizes.distinct().take(MAX_WIDGET_SIZES)
    }

    /**
     * [sizes] as they should be passed to RemoteViews. Android skips a version that is
     * taller than the widget, and launchers can list a few dp more than they give (a
     * folded Pixel 9 Pro Fold: 259 for 247), so heights are lowered a little. Not where
     * the launcher also lists a slightly lower height: then the exact one is known, and
     * lowering both would make the taller one win.
     */
    fun withHeightTolerance(sizes: List<SizeF>): List<SizeF> = sizes.map { size ->
        val lowered = size.height * HEIGHT_TOLERANCE
        val listsSlightlyLower = sizes.any {
            abs(it.width - size.width) < 1f && it.height >= lowered && it.height < size.height
        }
        if (listsSlightlyLower) size else SizeF(size.width, lowered)
    }

    /**
     * Fetch weather natively via Open-Meteo API.
     * Runs asynchronously on a background thread and updates widget on completion.
     *
     * @param pendingResult PendingResult from goAsync() to keep the
     *   calling BroadcastReceiver's process alive until the fetch completes.
     */
    fun fetchWeather(context: Context, pendingResult: BroadcastReceiver.PendingResult? = null) {
        Log.d(TAG, "Triggering native weather fetch")
        executor.execute {
            try {
                WeatherFetcher.fetchAndUpdateSync(context)
            } catch (e: Exception) {
                Log.e(TAG, "Weather fetch failed", e)
            } finally {
                pendingResult?.finish()
            }
        }
    }

    /**
     * Fetch weather synchronously via Open-Meteo API.
     * Blocks until fetch completes. Call from a background thread only
     * (e.g., WorkManager's doWork()).
     */
    fun fetchWeatherSync(context: Context) {
        Log.d(TAG, "Triggering native weather fetch (sync)")
        WeatherFetcher.fetchAndUpdateSync(context)
    }

    /**
     * Check if weather data is stale: older than STALE_THRESHOLD_MS, or for another
     * place than the user wants.
     * @return true if data should be refreshed
     */
    fun isWeatherDataStale(context: Context): Boolean {
        val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        // Read as string (stored for home_widget compatibility)
        val lastUpdate = prefs.getString(KEY_LAST_WEATHER_UPDATE, null)?.toLongOrNull() ?: 0L
        val ageMs = System.currentTimeMillis() - lastUpdate
        val isStale = ageMs > STALE_THRESHOLD_MS || WeatherFetcher.isForecastForOtherPlace(context)

        val ageMinutes = ageMs / 60000
        Log.d(TAG, "Weather data age: ${ageMinutes}min, stale: $isStale")

        return isStale
    }

    /**
     * Check if chart re-render is needed based on:
     * 1. 30-minute boundary crossed since last render (now indicator moved)
     * 2. Weather data updated since last render (background fetch while locked)
     * @return true if re-render is needed
     */
    fun isRerenderNeeded(context: Context): Boolean {
        val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        val lastRenderTime = prefs.getLong(KEY_LAST_RENDER_TIME, 0)
        // Read as string (stored for home_widget compatibility)
        val lastWeatherUpdate = prefs.getString(KEY_LAST_WEATHER_UPDATE, null)?.toLongOrNull() ?: 0L
        val now = System.currentTimeMillis()

        // Check if weather was updated since last render
        if (lastWeatherUpdate > lastRenderTime) {
            Log.d(TAG, "Re-render needed: weather updated since last render")
            return true
        }

        // Check if we crossed a 30-minute boundary
        // Floor divide by 30 min to get the "slot" number
        val lastSlot = lastRenderTime / HALF_HOUR_MS
        val currentSlot = now / HALF_HOUR_MS
        if (currentSlot > lastSlot) {
            Log.d(TAG, "Re-render needed: crossed 30-min boundary (slot $lastSlot -> $currentSlot)")
            return true
        }

        val minutesSinceRender = (now - lastRenderTime) / 60000
        Log.d(TAG, "Re-render not needed: ${minutesSinceRender}min since last render, same 30-min slot")
        return false
    }

    /**
     * Update the last render timestamp.
     * Call this after successful render.
     */
    fun updateLastRenderTime(context: Context) {
        val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        prefs.edit().putLong(KEY_LAST_RENDER_TIME, System.currentTimeMillis()).apply()
    }

    /**
     * Re-render all widgets only if needed (30-min boundary crossed or weather updated).
     * More efficient than unconditional re-render on every screen unlock.
     */
    fun rerenderAllWidgetsIfNeeded(context: Context) {
        if (isRerenderNeeded(context)) {
            rerenderAllWidgetsNative(context)
        }
    }

    /**
     * Whether the widget is frozen by the user's battery setting: battery usage is
     * "Restricted" (background usage off) and at least one widget is placed.
     *
     * A restricted app gets no alarms, jobs or BOOT_COMPLETED while in the
     * background, so every refresh path waits until the app is opened. Without a
     * placed widget there is nothing to warn about. Apps can't lift the
     * restriction themselves; the user must change it in system settings.
     */
    fun isWidgetBackgroundRestricted(context: Context): Boolean {
        val activityManager = context.getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
        return activityManager.isBackgroundRestricted && isWidgetPlaced(context)
    }

    /** Whether at least one widget, of any type, is on a home screen. */
    fun isWidgetPlaced(context: Context): Boolean {
        val appWidgetManager = AppWidgetManager.getInstance(context)
        return WIDGET_PROVIDERS.any { providerClass ->
            appWidgetManager.getAppWidgetIds(ComponentName(context, providerClass)).isNotEmpty()
        }
    }

    /**
     * What the app can do about a missing widget: "placed" (nothing to do), "canPin"
     * (the launcher can add one from within the app) or "manual" (the user has to add
     * it from the launcher). Mirrored by `WidgetPlacement` on the Dart side.
     */
    fun widgetPlacement(context: Context): String = when {
        isWidgetPlaced(context) -> "placed"
        AppWidgetManager.getInstance(context).isRequestPinAppWidgetSupported -> "canPin"
        else -> "manual"
    }

    /**
     * Ask the launcher to show its "add widget" dialog for the weekly or the 48-hour
     * widget, with the user's own forecast as the preview. False when the launcher
     * doesn't support it; true says only that the dialog was requested, not that the
     * user accepted. Draws charts, so call it off the main thread.
     */
    fun requestPinWidget(context: Context, weekly: Boolean): Boolean {
        val provider = if (weekly) MeteogramWeeklyWidgetProvider() else MeteogramWidgetProvider()
        val extras = Bundle().apply {
            putParcelable(AppWidgetManager.EXTRA_APPWIDGET_PREVIEW, provider.buildPreview(context))
        }
        return AppWidgetManager.getInstance(context)
            .requestPinAppWidget(ComponentName(context, provider.javaClass), extras, null)
    }

    /**
     * Trigger native widget update for every registered provider type.
     * This calls AppWidgetManager directly, which invokes onUpdate()
     * on each provider and uses native SVG generation (no Dart/Flutter involved).
     */
    fun rerenderAllWidgetsNative(context: Context) {
        val appWidgetManager = AppWidgetManager.getInstance(context)
        for (providerClass in WIDGET_PROVIDERS) {
            try {
                val componentName = ComponentName(context, providerClass)
                val widgetIds = appWidgetManager.getAppWidgetIds(componentName)

                if (widgetIds.isEmpty()) {
                    Log.d(TAG, "No ${providerClass.simpleName} widgets to update")
                    continue
                }

                Log.d(TAG, "Triggering native update for ${widgetIds.size} ${providerClass.simpleName} widgets")

                val intent = android.content.Intent(context, providerClass).apply {
                    action = AppWidgetManager.ACTION_APPWIDGET_UPDATE
                    putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, widgetIds)
                }
                context.sendBroadcast(intent)

                Log.d(TAG, "Native widget update triggered for ${providerClass.simpleName}: ${widgetIds.joinToString()}")
            } catch (e: Exception) {
                Log.e(TAG, "Failed to trigger native widget update for ${providerClass.simpleName}", e)
            }
        }
    }
}
