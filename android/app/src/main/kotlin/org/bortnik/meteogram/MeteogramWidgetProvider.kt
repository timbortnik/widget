package org.bortnik.meteogram

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.content.res.Configuration
import android.graphics.Bitmap
import android.os.Build
import android.graphics.Canvas
import android.os.Bundle
import android.util.Log
import android.util.SizeF
import android.util.TypedValue
import android.view.ContextThemeWrapper
import android.view.View
import android.widget.RemoteViews
import com.caverock.androidsvg.SVG
import java.io.ByteArrayInputStream
import java.io.File
import java.io.FileInputStream
import java.util.Locale

/**
 * Default (48-hour) meteogram widget provider. Also serves as the base class
 * for variants (e.g. the 7-day weekly widget) — subclasses override the
 * extension points to change layout or time range without
 * re-implementing the full RemoteViews update cycle.
 */
open class MeteogramWidgetProvider : AppWidgetProvider() {
    /** Layout resource used for this widget's RemoteViews. */
    protected open val layoutRes: Int = R.layout.meteogram_widget

    /** Logcat tag for this provider. */
    protected open val logTag: String = "MeteogramWidget"

    /** Slice of weather data to render in the chart. */
    protected open fun chartView(weatherData: WeatherData): ChartView =
        weatherData.getHourlyView()

    companion object {
        private const val KEY_WIDGET_IDS = "widget_ids"

        // Recovery bounds for updateWidgetWithRetry: how many times to shrink the
        // chart bitmaps when the launcher rejects an over-budget update, and the
        // pixel floor below which retrying is pointless.
        private const val MAX_UPDATE_ATTEMPTS = 4
        private const val MIN_CHART_DIMENSION_PX = 64

        // Size of the preview in the launcher's "add widget" dialog: about what
        // the default 4x2 cells measure on a phone.
        private const val PREVIEW_WIDTH_DP = 350
        private const val PREVIEW_HEIGHT_DP = 218
    }

    /**
     * This widget as it would look once placed, drawn from the cached forecast, for
     * the launcher's "add widget" dialog. Null when there is no forecast to draw.
     */
    fun buildPreview(context: Context): RemoteViews? {
        val weatherData = WeatherDataParser.parseFromPrefs(context) ?: return null
        val density = context.resources.displayMetrics.density
        val (widthPx, heightPx) = WidgetUtils.clampChartDimensions(
            context,
            (PREVIEW_WIDTH_DP * density).toInt(),
            (PREVIEW_HEIGHT_DP * density).toInt()
        )
        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        return buildWidgetViews(
            context, AppWidgetManager.INVALID_APPWIDGET_ID, prefs, weatherData, widthPx, heightPx,
            nativeOnly = true
        )
    }

    // One size the widget can be shown at: what the launcher calls it, and the
    // pixel size of the chart drawn for it.
    private class ChartSize(val dp: SizeF, val widthPx: Int, val heightPx: Int)

    private fun chartSizes(context: Context, options: Bundle): List<ChartSize> {
        val density = context.resources.displayMetrics.density
        val sizes = WidgetUtils.widgetSizes(options)
        val px = WidgetUtils.clampChartSizes(
            context,
            sizes.map { Pair((it.width * density).toInt(), (it.height * density).toInt()) }
        )
        return sizes.zip(px) { dp, (w, h) -> ChartSize(dp, w, h) }
    }

    // For when the launcher gives no size: the last known one, or a default.
    private fun fallbackSize(context: Context, prefs: SharedPreferences, widgetId: Int): ChartSize {
        // Saved dims can predate clampChartDimensions (e.g. upgraded from a build
        // that stored the raw launcher size), so clamp them too: a stale over-budget
        // value would otherwise OOM Bitmap.createBitmap and crash the receiver.
        val (w, h) = getWidgetDimensions(prefs, widgetId)
            ?.let { WidgetUtils.clampChartDimensions(context, it.first, it.second) }
            ?: Pair(WidgetUtils.DEFAULT_WIDTH_PX, WidgetUtils.DEFAULT_HEIGHT_PX)
        val density = context.resources.displayMetrics.density
        return ChartSize(SizeF(w / density, h / density), w, h)
    }

    private fun saveWidgetDimensions(prefs: SharedPreferences, widgetId: Int, widthPx: Int, heightPx: Int, density: Float) {
        prefs.edit()
            .putInt("widget_${widgetId}_width_px", widthPx)
            .putInt("widget_${widgetId}_height_px", heightPx)
            .putFloat("widget_${widgetId}_density", density)
            .commit()
    }

    private fun getWidgetDimensions(prefs: SharedPreferences, widgetId: Int): Pair<Int, Int>? {
        val width = prefs.getInt("widget_${widgetId}_width_px", 0)
        val height = prefs.getInt("widget_${widgetId}_height_px", 0)
        return if (width > 0 && height > 0) Pair(width, height) else null
    }

    /**
     * Check if device uses Fahrenheit based on locale.
     * US, Liberia, and Myanmar use Fahrenheit.
     */
    private fun usesFahrenheit(): Boolean {
        val country = Locale.getDefault().country
        return country in listOf("US", "LR", "MM")
    }

    /**
     * Generate SVG chart natively and render to bitmap.
     * @return Bitmap or null if generation fails
     */
    private fun generateChartBitmap(
        context: Context,
        weatherData: WeatherData,
        colors: SvgChartColors,
        width: Int,
        height: Int
    ): Bitmap? {
        if (width <= 0 || height <= 0) {
            Log.e(logTag, "Invalid dimensions for native SVG generation: ${width}x${height}")
            return null
        }

        return try {
            val view = chartView(weatherData)

            val generator = SvgChartGenerator()
            val svgString = generator.generate(
                data = view.data,
                nowIndex = view.nowIndex,
                latitude = weatherData.latitude,
                longitude = weatherData.longitude,
                colors = colors,
                width = width.toDouble(),
                height = height.toDouble(),
                locale = Locale.getDefault(),
                usesFahrenheit = usesFahrenheit(),
                faded = WidgetUtils.isOutdated(weatherData.fetchedAt)
            )

            renderSvgStringToBitmap(svgString, width, height)
        } catch (e: Exception) {
            Log.e(logTag, "Error generating native chart", e)
            null
        }
    }

    private fun renderSvgStringToBitmap(svgString: String, width: Int, height: Int): Bitmap? {
        return try {
            ByteArrayInputStream(svgString.toByteArray()).use { inputStream ->
                val svg = SVG.getFromInputStream(inputStream)
                svg.documentWidth = width.toFloat()
                svg.documentHeight = height.toFloat()

                val bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
                val canvas = Canvas(bitmap)
                svg.renderToCanvas(canvas)
                bitmap
            }
        } catch (e: Exception) {
            Log.e(logTag, "Error rendering SVG string to bitmap", e)
            null
        } catch (e: OutOfMemoryError) {
            // A too-large bitmap allocation is an Error, not an Exception, so it
            // would escape the catch above and crash the in-process receiver.
            // Degrade to null (caller falls back to a smaller render/placeholder).
            Log.e(logTag, "Out of memory rendering SVG string to bitmap (${width}x$height)", e)
            null
        }
    }

    /**
     * Apply the user's in-app theme choice to the widget. By default the layout
     * switches the light/dark charts via night-mode resource qualifiers and the
     * card uses ?android:attr/colorBackground (the "system" option); a manual
     * Light/Dark choice overrides both here so the widget matches the app.
     */
    private fun applyThemeOverride(context: Context, views: RemoteViews) {
        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        val mode = prefs.getString(WidgetUtils.KEY_THEME_MODE, null)
        val visibility = WidgetUtils.chartVisibilityForThemeMode(mode) ?: return
        views.setViewVisibility(R.id.widget_light, visibility.first)
        views.setViewVisibility(R.id.widget_dark, visibility.second)
        // The visible "card" is the widget root background, which otherwise only
        // tracks the system night mode — force it to match the chosen theme.
        views.setInt(
            R.id.widget_root,
            "setBackgroundColor",
            resolveColorBackground(context, night = mode == "dark")
        )
    }

    /**
     * Resolve ?android:attr/colorBackground as it would be inflated under the
     * given night mode, so a forced theme's card matches the system look.
     */
    private fun resolveColorBackground(context: Context, night: Boolean): Int {
        val config = Configuration(context.resources.configuration)
        val nightFlag = if (night) Configuration.UI_MODE_NIGHT_YES else Configuration.UI_MODE_NIGHT_NO
        // Split the mask and the set onto separate statements so no single line
        // mixes `and`/`or` (avoids CodeQL's operator-precedence-whitespace alert).
        val modeWithoutNight = config.uiMode and Configuration.UI_MODE_NIGHT_MASK.inv()
        config.uiMode = modeWithoutNight or nightFlag
        val themed = ContextThemeWrapper(
            context.createConfigurationContext(config),
            R.style.WidgetTheme
        )
        val tv = TypedValue()
        themed.theme.resolveAttribute(android.R.attr.colorBackground, tv, true)
        return if (tv.resourceId != 0) themed.getColor(tv.resourceId) else tv.data
    }

    private fun updateWidgetIdsList(context: Context, widgetIds: IntArray) {
        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        val idsString = widgetIds.joinToString(",")
        prefs.edit().putString(KEY_WIDGET_IDS, idsString).commit()
        Log.d(logTag, "Updated widget IDs list: $idsString")
    }

    private fun cleanupDeletedWidgets(context: Context, deletedIds: IntArray) {
        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        val editor = prefs.edit()
        for (widgetId in deletedIds) {
            editor.remove("widget_${widgetId}_width_px")
            editor.remove("widget_${widgetId}_height_px")
            editor.remove("widget_${widgetId}_density")
            editor.remove("svg_path_light_$widgetId")
            editor.remove("svg_path_dark_$widgetId")
            Log.d(logTag, "Cleaned up data for deleted widget $widgetId")
        }
        editor.commit()
    }

    private fun renderSvgToBitmap(svgPath: String, width: Int, height: Int): Bitmap? {
        if (width <= 0 || height <= 0) {
            Log.e(logTag, "Invalid dimensions for SVG rendering: ${width}x${height}")
            return null
        }

        return try {
            FileInputStream(svgPath).use { inputStream ->
                val svg = SVG.getFromInputStream(inputStream)
                svg.documentWidth = width.toFloat()
                svg.documentHeight = height.toFloat()

                val bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
                val canvas = Canvas(bitmap)
                svg.renderToCanvas(canvas)
                bitmap
            }
        } catch (e: Exception) {
            Log.e(logTag, "Error rendering SVG", e)
            null
        } catch (e: OutOfMemoryError) {
            // See renderSvgStringToBitmap: OOM is an Error, caught here so an
            // over-budget allocation degrades to null instead of crashing.
            Log.e(logTag, "Out of memory rendering SVG (${width}x$height)", e)
            null
        }
    }

    private fun loadChartBitmap(svgPath: String?, width: Int, height: Int): Bitmap? {
        if (svgPath != null) {
            val svgFile = File(svgPath)
            if (svgFile.exists()) {
                val bitmap = renderSvgToBitmap(svgPath, width, height)
                if (bitmap != null) {
                    Log.d(logTag, "Loaded chart from SVG: $svgPath")
                    return bitmap
                }
            }
        }

        return null
    }

    /**
     * Push [buildViews]'s RemoteViews to the launcher, shrinking the chart
     * bitmaps and retrying if the launcher rejects the update for exceeding its
     * per-widget bitmap-memory budget (`updateAppWidget` throws
     * IllegalArgumentException).
     *
     * [WidgetUtils.clampChartDimensions] should keep us under the budget, but the
     * launcher's budget basis can differ from our displayMetrics (split-screen,
     * multi-window, third-party launchers). Without recovery a single rejection
     * freezes the widget permanently — every later update recomputes the same
     * over-budget size and is rejected again, fixable only by re-creating the
     * widget. The chart is vector, so a lower-res raster stretched FIT_XY looks
     * identical; halving both dimensions quarters the bitmap memory and almost
     * always fits on the first retry.
     *
     * @param sizes every size the widget can be shown at; the launcher picks the
     *   matching one, e.g. when the home screen rotates.
     * @param buildViews builds the complete RemoteViews for the given pixel size,
     *   or null if there's nothing to show at that size (caller handles it).
     */
    private fun updateWidgetWithRetry(
        appWidgetManager: AppWidgetManager,
        appWidgetId: Int,
        sizes: List<ChartSize>,
        buildViews: (width: Int, height: Int) -> RemoteViews?
    ) {
        var divisor = 1
        for (attempt in 0 until MAX_UPDATE_ATTEMPTS) {
            val bySize = sizes.mapNotNull { size ->
                buildViews(size.widthPx / divisor, size.heightPx / divisor)?.let { size.dp to it }
            }
            val views = combineSizes(bySize) ?: return
            try {
                appWidgetManager.updateAppWidget(appWidgetId, views)
                if (attempt == 0) {
                    Log.d(logTag, "Updated widget $appWidgetId")
                } else {
                    Log.w(logTag, "Updated widget $appWidgetId at 1/$divisor size after $attempt retr${if (attempt == 1) "y" else "ies"}")
                }
                return
            } catch (e: Exception) {
                Log.e(logTag, "Widget $appWidgetId update rejected at 1/$divisor size (attempt ${attempt + 1}/$MAX_UPDATE_ATTEMPTS)", e)
                divisor *= 2
                if (sizes.any { minOf(it.widthPx, it.heightPx) / divisor < MIN_CHART_DIMENSION_PX }) break
            }
        }
        Log.e(logTag, "Gave up updating widget $appWidgetId — could not fit launcher bitmap budget")
    }

    // One RemoteViews that shows the version matching the widget's current size.
    private fun combineSizes(bySize: List<Pair<SizeF, RemoteViews>>): RemoteViews? = when {
        bySize.size < 2 -> bySize.firstOrNull()?.second
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.S -> {
            val (sizes, views) = bySize.unzip()
            RemoteViews(WidgetUtils.withHeightTolerance(sizes).zip(views).toMap())
        }
        // Android 11 can only tell landscape from portrait.
        else -> RemoteViews(bySize[1].second, bySize[0].second)
    }

    /**
     * Build the complete RemoteViews for one widget at the given pixel size:
     * click intent, native light/dark charts (falling back to saved SVG files,
     * then a "tap to load" placeholder), refresh indicator, and theme override.
     * Deterministic for the given inputs and safe to re-invoke at a smaller size,
     * so [updateWidgetWithRetry] can rebuild it when the launcher rejects an
     * over-budget update.
     *
     * @param nativeOnly when true (the resize path), skip the saved-SVG-file
     *   fallback and the placeholder and return null if no native chart could be
     *   generated, so the caller can trigger a weather fetch instead.
     */
    private fun buildWidgetViews(
        context: Context,
        appWidgetId: Int,
        prefs: SharedPreferences,
        weatherData: WeatherData?,
        widthPx: Int,
        heightPx: Int,
        nativeOnly: Boolean = false
    ): RemoteViews? {
        val views = RemoteViews(context.packageName, layoutRes)

        val intent = Intent(context, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
            setPackage(context.packageName)
        }
        val pendingIntent = PendingIntent.getActivity(
            context, 0, intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        views.setOnClickPendingIntent(R.id.widget_root, pendingIntent)

        var hasChart = false

        if (weatherData != null && widthPx > 0 && heightPx > 0) {
            val lightColors = WidgetChartColors.get(context, isLight = true)
            val lightBitmap = generateChartBitmap(context, weatherData, lightColors, widthPx, heightPx)
            if (lightBitmap != null) {
                views.setImageViewBitmap(R.id.widget_chart_light, lightBitmap)
                hasChart = true
                Log.d(logTag, "Widget $appWidgetId native light chart generated")
            }

            val darkColors = WidgetChartColors.get(context, isLight = false)
            val darkBitmap = generateChartBitmap(context, weatherData, darkColors, widthPx, heightPx)
            if (darkBitmap != null) {
                views.setImageViewBitmap(R.id.widget_chart_dark, darkBitmap)
                hasChart = true
                Log.d(logTag, "Widget $appWidgetId native dark chart generated")
            }
        }

        // Resize wants a freshly generated chart only: skip the stale-file
        // fallback/placeholder and signal the caller to fetch instead.
        if (nativeOnly) {
            if (!hasChart) return null
        } else if (!hasChart) {
            val svgLightPath = prefs.getString("svg_path_light_$appWidgetId", null)
                ?: prefs.getString("svg_path_light", null)
            val svgDarkPath = prefs.getString("svg_path_dark_$appWidgetId", null)
                ?: prefs.getString("svg_path_dark", null)
            Log.d(logTag, "Widget $appWidgetId falling back to SVG files - light: $svgLightPath, dark: $svgDarkPath")

            val lightBitmap = loadChartBitmap(svgLightPath, widthPx, heightPx)
            if (lightBitmap != null) {
                views.setImageViewBitmap(R.id.widget_chart_light, lightBitmap)
                hasChart = true
                Log.d(logTag, "Widget $appWidgetId light chart loaded from file")
            }

            val darkBitmap = loadChartBitmap(svgDarkPath, widthPx, heightPx)
            if (darkBitmap != null) {
                views.setImageViewBitmap(R.id.widget_chart_dark, darkBitmap)
                hasChart = true
                Log.d(logTag, "Widget $appWidgetId dark chart loaded from file")
            }
        }

        if (!hasChart) {
            // Clear the chart that may still be on screen from before the forecast ran out.
            views.setImageViewResource(R.id.widget_chart_light, 0)
            views.setImageViewResource(R.id.widget_chart_dark, 0)
            views.setViewVisibility(R.id.widget_placeholder, View.VISIBLE)
            Log.d(logTag, "Widget $appWidgetId showing placeholder - no weather data")
        } else {
            views.setViewVisibility(R.id.widget_placeholder, View.GONE)
        }

        // Set even when there is nothing to say: launchers apply updates to the views
        // already on screen, so an old message would stay.
        val outdatedLabel = weatherData?.let { WidgetUtils.outdatedLabel(context, it.fetchedAt) }
        for (id in listOf(R.id.widget_updated_light, R.id.widget_updated_dark)) {
            views.setTextViewText(id, outdatedLabel)
            views.setViewVisibility(id, if (outdatedLabel == null) View.GONE else View.VISIBLE)
        }

        views.setViewVisibility(R.id.widget_refresh_indicator, View.GONE)
        if (hasChart) {
            applyThemeOverride(context, views)
        }

        return views
    }

    override fun onAppWidgetOptionsChanged(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetId: Int,
        newOptions: Bundle
    ) {
        Log.d(logTag, "Widget $appWidgetId resized")

        val sizes = chartSizes(context, newOptions)
        Log.d(logTag, "Widget $appWidgetId new sizes: ${sizes.joinToString { "${it.dp}dp = ${it.widthPx}x${it.heightPx}px" }}")

        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)

        sizes.firstOrNull()?.let {
            saveWidgetDimensions(prefs, appWidgetId, it.widthPx, it.heightPx, context.resources.displayMetrics.density)
        }

        prefs.edit()
            .putBoolean("widget_resized", true)
            .commit()

        val weatherData = WeatherDataParser.parseFromPrefs(context)
        if (weatherData != null && sizes.isNotEmpty()) {
            Log.d(logTag, "Generating native chart for resize")

            var rendered = false
            // Clamping should keep us under the launcher's bitmap budget; if a
            // host rejects the update anyway, updateWidgetWithRetry shrinks and
            // retries rather than letting the throw freeze the widget forever.
            // nativeOnly: on resize we want only a freshly generated chart (no
            // stale-file/placeholder fallback), so a null result falls through to
            // the weather fetch below.
            updateWidgetWithRetry(appWidgetManager, appWidgetId, sizes) { w, h ->
                buildWidgetViews(context, appWidgetId, prefs, weatherData, w, h, nativeOnly = true)
                    ?.also { rendered = true }
            }
            if (rendered) return
        }

        Log.d(logTag, "Native generation failed or no weather data, triggering weather fetch")
        WidgetUtils.fetchWeather(context, goAsync())
    }

    override fun onDeleted(context: Context, appWidgetIds: IntArray) {
        super.onDeleted(context, appWidgetIds)
        Log.d(logTag, "Widgets deleted: ${appWidgetIds.joinToString()}")
        cleanupDeletedWidgets(context, appWidgetIds)
    }

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        // Open the shared store directly (previously supplied by HomeWidgetProvider).
        val widgetData = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        Log.d(logTag, "onUpdate called for ${appWidgetIds.size} widgets: ${appWidgetIds.joinToString()}")

        updateWidgetIdsList(context, appWidgetIds)

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            MaterialYouColorExtractor.updateColorsIfChanged(context)
        }

        val weatherData = WeatherDataParser.parseFromPrefs(context)

        for (appWidgetId in appWidgetIds) {
            val options = appWidgetManager.getAppWidgetOptions(appWidgetId)
            val sizes = chartSizes(context, options)
            Log.d(logTag, "Widget $appWidgetId sizes: ${sizes.joinToString { "${it.dp}dp = ${it.widthPx}x${it.heightPx}px" }}")

            sizes.firstOrNull()?.let {
                saveWidgetDimensions(widgetData, appWidgetId, it.widthPx, it.heightPx, context.resources.displayMetrics.density)
            }

            // Clamping should keep the chart bitmaps under the launcher's
            // budget; if a host rejects the update anyway, updateWidgetWithRetry
            // shrinks and retries so the widget never freezes permanently.
            val shownSizes = sizes.ifEmpty { listOf(fallbackSize(context, widgetData, appWidgetId)) }
            updateWidgetWithRetry(appWidgetManager, appWidgetId, shownSizes) { w, h ->
                buildWidgetViews(context, appWidgetId, widgetData, weatherData, w, h)
            }
        }

        WidgetUtils.updateLastRenderTime(context)
    }
}
