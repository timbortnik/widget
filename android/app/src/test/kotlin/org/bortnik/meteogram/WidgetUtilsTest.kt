package org.bortnik.meteogram

import android.app.ActivityManager
import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.os.Build
import android.os.Bundle
import android.util.SizeF
import android.view.View
import androidx.test.core.app.ApplicationProvider
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.TimeZone
import org.json.JSONArray
import org.json.JSONObject
import org.junit.Assert.*
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config

/**
 * Unit tests for WidgetUtils using Robolectric.
 */
@RunWith(RobolectricTestRunner::class)
class WidgetUtilsTest {

    private lateinit var context: Context

    @Before
    fun setUp() {
        context = ApplicationProvider.getApplicationContext()
        // Clear SharedPreferences before each test
        context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
            .edit()
            .clear()
            .commit()
    }

    @Test
    fun `isWeatherDataStale returns true when no last update`() {
        val isStale = WidgetUtils.isWeatherDataStale(context)

        assertTrue("Should be stale when no last update exists", isStale)
    }

    @Test
    fun `isWeatherDataStale returns true when data is old`() {
        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        val oldTime = System.currentTimeMillis() - (20 * 60 * 1000) // 20 minutes ago
        prefs.edit()
            .putString(WidgetUtils.KEY_LAST_WEATHER_UPDATE, oldTime.toString())
            .commit()

        val isStale = WidgetUtils.isWeatherDataStale(context)

        assertTrue("Should be stale when data is > 15 min old", isStale)
    }

    @Test
    fun `isWeatherDataStale returns false when data is fresh`() {
        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        val recentTime = System.currentTimeMillis() - (5 * 60 * 1000) // 5 minutes ago
        prefs.edit()
            .putString(WidgetUtils.KEY_LAST_WEATHER_UPDATE, recentTime.toString())
            .commit()

        val isStale = WidgetUtils.isWeatherDataStale(context)

        assertFalse("Should not be stale when data is < 15 min old", isStale)
    }

    @Test
    fun `isWeatherDataStale returns true at exactly 15 minutes`() {
        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        val exactlyStaleTime = System.currentTimeMillis() - WidgetUtils.STALE_THRESHOLD_MS - 1
        prefs.edit()
            .putString(WidgetUtils.KEY_LAST_WEATHER_UPDATE, exactlyStaleTime.toString())
            .commit()

        val isStale = WidgetUtils.isWeatherDataStale(context)

        assertTrue("Should be stale when data is exactly at threshold", isStale)
    }

    @Test
    fun `isRerenderNeeded returns true when never rendered`() {
        val isNeeded = WidgetUtils.isRerenderNeeded(context)

        assertTrue("Should need re-render when never rendered before", isNeeded)
    }

    @Test
    fun `isRerenderNeeded returns true when weather updated since last render`() {
        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        val now = System.currentTimeMillis()

        prefs.edit()
            .putLong(WidgetUtils.KEY_LAST_RENDER_TIME, now - 60_000) // 1 min ago
            .putString(WidgetUtils.KEY_LAST_WEATHER_UPDATE, now.toString()) // Just now
            .commit()

        val isNeeded = WidgetUtils.isRerenderNeeded(context)

        assertTrue("Should need re-render when weather updated since last render", isNeeded)
    }

    @Test
    fun `isRerenderNeeded returns false when recently rendered and no weather update`() {
        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        val now = System.currentTimeMillis()

        prefs.edit()
            .putLong(WidgetUtils.KEY_LAST_RENDER_TIME, now) // Just now
            .putString(WidgetUtils.KEY_LAST_WEATHER_UPDATE, (now - 60_000).toString()) // 1 min before render
            .commit()

        val isNeeded = WidgetUtils.isRerenderNeeded(context)

        assertFalse("Should not need re-render when recently rendered", isNeeded)
    }

    @Test
    fun `isRerenderNeeded returns true when 30-min boundary crossed`() {
        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        val now = System.currentTimeMillis()
        val halfHourMs = 30 * 60 * 1000L

        // Set last render to previous 30-min slot
        val lastRenderTime = ((now / halfHourMs) - 1) * halfHourMs

        prefs.edit()
            .putLong(WidgetUtils.KEY_LAST_RENDER_TIME, lastRenderTime)
            .putString(WidgetUtils.KEY_LAST_WEATHER_UPDATE, (lastRenderTime - 60_000).toString())
            .commit()

        val isNeeded = WidgetUtils.isRerenderNeeded(context)

        assertTrue("Should need re-render when 30-min boundary crossed", isNeeded)
    }

    @Test
    fun `updateLastRenderTime updates the timestamp`() {
        val before = System.currentTimeMillis()

        WidgetUtils.updateLastRenderTime(context)

        val after = System.currentTimeMillis()
        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        val savedTime = prefs.getLong(WidgetUtils.KEY_LAST_RENDER_TIME, 0)

        assertTrue("Saved time should be >= before", savedTime >= before)
        assertTrue("Saved time should be <= after", savedTime <= after)
    }

    @Test
    fun `getWidgetDimensions returns defaults when not set`() {
        val (width, height) = WidgetUtils.getWidgetDimensions(context)

        assertEquals(WidgetUtils.DEFAULT_WIDTH_PX, width)
        assertEquals(WidgetUtils.DEFAULT_HEIGHT_PX, height)
    }

    @Test
    fun `getWidgetDimensions returns saved values`() {
        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        prefs.edit()
            .putInt(WidgetUtils.KEY_WIDGET_WIDTH_PX, 800)
            .putInt(WidgetUtils.KEY_WIDGET_HEIGHT_PX, 400)
            .commit()

        val (width, height) = WidgetUtils.getWidgetDimensions(context)

        assertEquals(800, width)
        assertEquals(400, height)
    }

    @Test
    fun `getWidgetDimensions returns defaults for invalid values`() {
        val prefs = context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
        prefs.edit()
            .putInt(WidgetUtils.KEY_WIDGET_WIDTH_PX, 0)
            .putInt(WidgetUtils.KEY_WIDGET_HEIGHT_PX, -1)
            .commit()

        val (width, height) = WidgetUtils.getWidgetDimensions(context)

        assertEquals(WidgetUtils.DEFAULT_WIDTH_PX, width)
        assertEquals(WidgetUtils.DEFAULT_HEIGHT_PX, height)
    }

    @Test
    fun `chartVisibilityForThemeMode forces light chart for light`() {
        val visibility = WidgetUtils.chartVisibilityForThemeMode("light")

        assertEquals(Pair(View.VISIBLE, View.GONE), visibility)
    }

    @Test
    fun `chartVisibilityForThemeMode forces dark chart for dark`() {
        val visibility = WidgetUtils.chartVisibilityForThemeMode("dark")

        assertEquals(Pair(View.GONE, View.VISIBLE), visibility)
    }

    @Test
    fun `chartVisibilityForThemeMode defers to system for system`() {
        assertNull(WidgetUtils.chartVisibilityForThemeMode("system"))
    }

    @Test
    fun `chartVisibilityForThemeMode defers to system when unset`() {
        assertNull(WidgetUtils.chartVisibilityForThemeMode(null))
    }

    @Test
    fun `chartVisibilityForThemeMode defers to system for unknown value`() {
        assertNull(WidgetUtils.chartVisibilityForThemeMode("bogus"))
    }

    // ---- clampChartDimensions ----
    //
    // The widget sets two bitmaps (light + dark) per update, and the launcher
    // rejects updates whose total bitmap memory exceeds 1.5 x screen area,
    // crashing the in-process receiver. So each bitmap must fit 0.75 x screen.

    private fun setScreen(width: Int, height: Int) {
        val dm = context.resources.displayMetrics
        dm.widthPixels = width
        dm.heightPixels = height
    }

    private fun screenArea(): Long {
        val dm = context.resources.displayMetrics
        return dm.widthPixels.toLong() * dm.heightPixels.toLong()
    }

    /**
     * Each bitmap must stay within clampChartDimensions' 0.6x-screen target —
     * the safety margin below the launcher's hard 0.75x-per-bitmap (1.5x-total)
     * limit. Asserting the 0.6 target, not just the 0.75 cap, locks in the
     * margin so a regression that loosens it is caught.
     */
    private fun assertFitsBudget(w: Int, h: Int) {
        val area = w.toLong() * h.toLong()
        assertTrue(
            "bitmap area $area must be <= 0.6x screen ${screenArea()}",
            area <= (screenArea() * 3L) / 5L
        )
    }

    @Test
    fun `clampChartDimensions leaves in-budget dimensions unchanged`() {
        setScreen(1080, 2400)
        val (w, h) = WidgetUtils.clampChartDimensions(context, 800, 400)
        assertEquals(800, w)
        assertEquals(400, h)
    }

    @Test
    fun `clampChartDimensions scales a full-screen request to fit the budget`() {
        setScreen(1080, 2400)
        val dm = context.resources.displayMetrics
        val (w, h) = WidgetUtils.clampChartDimensions(context, dm.widthPixels, dm.heightPixels)
        assertFitsBudget(w, h)
        // Aspect ratio preserved (within integer rounding).
        assertEquals(
            dm.widthPixels.toDouble() / dm.heightPixels,
            w.toDouble() / h,
            0.02
        )
    }

    @Test
    fun `clampChartDimensions clamps a very tall narrow widget`() {
        setScreen(1440, 3120)
        // Smart Launcher can request a widget far taller than the screen.
        val (w, h) = WidgetUtils.clampChartDimensions(context, 600, 12000)
        assertFitsBudget(w, h)
        assertTrue("clamped dims stay positive", w >= 1 && h >= 1)
        assertEquals(600.0 / 12000.0, w.toDouble() / h, 0.02)
    }

    @Test
    fun `clampChartDimensions returns non-positive dimensions unchanged`() {
        setScreen(1080, 2400)
        assertEquals(Pair(0, 500), WidgetUtils.clampChartDimensions(context, 0, 500))
        assertEquals(Pair(-1, -1), WidgetUtils.clampChartDimensions(context, -1, -1))
    }

    @Test
    fun `clampChartSizes keeps sizes that fit together`() {
        setScreen(1080, 2400)
        val sizes = listOf(Pair(1000, 600), Pair(1400, 400))
        assertEquals(sizes, WidgetUtils.clampChartSizes(context, sizes))
    }

    @Test
    fun `clampChartSizes fits all sizes together into the budget`() {
        setScreen(1080, 2400)
        // Each fits on its own, both together don't.
        val sizes = listOf(Pair(1000, 1500), Pair(2000, 700))
        val clamped = WidgetUtils.clampChartSizes(context, sizes)

        val area = clamped.sumOf { (w, h) -> w.toLong() * h }
        assertTrue("total $area must be <= 0.6x screen", area <= screenArea() * 3L / 5L)
        for ((before, after) in sizes.zip(clamped)) {
            assertEquals(before.first.toDouble() / before.second, after.first.toDouble() / after.second, 0.02)
        }
    }

    // ---- widgetSizes ----

    private fun sizeOptions(minW: Int, maxW: Int, minH: Int, maxH: Int) = Bundle().apply {
        putInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, minW)
        putInt(AppWidgetManager.OPTION_APPWIDGET_MAX_WIDTH, maxW)
        putInt(AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT, minH)
        putInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT, maxH)
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R])
    fun `widgetSizes gives portrait then landscape before Android 12`() {
        assertEquals(
            listOf(SizeF(440f, 256f), SizeF(583f, 230f)),
            WidgetUtils.widgetSizes(sizeOptions(440, 583, 230, 256))
        )
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.S])
    fun `widgetSizes uses every size the launcher lists`() {
        val listed = arrayListOf(SizeF(350f, 218f), SizeF(600f, 180f), SizeF(440f, 256f), SizeF(350f, 218f))
        val options = sizeOptions(350, 600, 180, 256)
        options.putParcelableArrayList(AppWidgetManager.OPTION_APPWIDGET_SIZES, listed)
        assertEquals(listed.distinct(), WidgetUtils.widgetSizes(options))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.S])
    fun `widgetSizes falls back when the launcher lists none`() {
        assertEquals(
            listOf(SizeF(440f, 256f), SizeF(583f, 230f)),
            WidgetUtils.widgetSizes(sizeOptions(440, 583, 230, 256))
        )
    }

    @Test
    fun `widgetSizes gives one size when both orientations match`() {
        assertEquals(listOf(SizeF(350f, 218f)), WidgetUtils.widgetSizes(sizeOptions(350, 350, 218, 218)))
    }

    @Test
    fun `widgetSizes is empty when the launcher gives no size`() {
        assertEquals(emptyList<SizeF>(), WidgetUtils.widgetSizes(Bundle()))
    }

    @Test
    fun `withHeightTolerance lowers heights except above a slightly lower one`() {
        val sizes = listOf(SizeF(360f, 224f), SizeF(360f, 218f), SizeF(289f, 220f), SizeF(360f, 100f))
        assertEquals(
            listOf(SizeF(360f, 224f), SizeF(360f, 218f * 0.95f), SizeF(289f, 220f * 0.95f), SizeF(360f, 100f * 0.95f)),
            WidgetUtils.withHeightTolerance(sizes)
        )
    }

    private fun setBackgroundRestricted(restricted: Boolean) {
        val activityManager = context.getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
        shadowOf(activityManager).setBackgroundRestricted(restricted)
    }

    private fun placeWidget(widgetId: Int, providerClass: Class<*>) {
        shadowOf(AppWidgetManager.getInstance(context))
            .bindAppWidgetId(widgetId, ComponentName(context, providerClass))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R]) // isBackgroundRestricted is API 28+; default run is API 23
    fun `isWidgetBackgroundRestricted is false when background usage is allowed`() {
        setBackgroundRestricted(false)
        placeWidget(1, MeteogramWidgetProvider::class.java)

        assertFalse(WidgetUtils.isWidgetBackgroundRestricted(context))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R]) // isBackgroundRestricted is API 28+; default run is API 23
    fun `isWidgetBackgroundRestricted is false when restricted but no widget is placed`() {
        setBackgroundRestricted(true)

        assertFalse(WidgetUtils.isWidgetBackgroundRestricted(context))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R]) // isBackgroundRestricted is API 28+; default run is API 23
    fun `isWidgetBackgroundRestricted is true when restricted with a 48h widget placed`() {
        setBackgroundRestricted(true)
        placeWidget(1, MeteogramWidgetProvider::class.java)

        assertTrue(WidgetUtils.isWidgetBackgroundRestricted(context))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R]) // isBackgroundRestricted is API 28+; default run is API 23
    fun `isWidgetBackgroundRestricted is true when restricted with only a weekly widget placed`() {
        setBackgroundRestricted(true)
        placeWidget(2, MeteogramWeeklyWidgetProvider::class.java)

        assertTrue(WidgetUtils.isWidgetBackgroundRestricted(context))
    }

    private fun setPinSupported(supported: Boolean) {
        shadowOf(AppWidgetManager.getInstance(context)).setRequestPinAppWidgetSupported(supported)
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R]) // Pinning is API 26+; the default run is older
    fun `widgetPlacement offers pinning only when the launcher supports it`() {
        setPinSupported(true)
        assertEquals("canPin", WidgetUtils.widgetPlacement(context))

        setPinSupported(false)
        assertEquals("manual", WidgetUtils.widgetPlacement(context))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R]) // Pinning is API 26+; the default run is older
    fun `widgetPlacement is placed with either widget type`() {
        setPinSupported(true)
        placeWidget(1, MeteogramWeeklyWidgetProvider::class.java)
        assertEquals("placed", WidgetUtils.widgetPlacement(context))

        placeWidget(2, MeteogramWidgetProvider::class.java)
        assertEquals("placed", WidgetUtils.widgetPlacement(context))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R]) // Pinning is API 26+; the default run is older
    fun `requestPinWidget is false when the launcher does not support it`() {
        setPinSupported(false)
        assertFalse(WidgetUtils.requestPinWidget(context, weekly = false))
    }

    /** Cache 72 hours of weather from 12 hours before [fetchedAt], as the fetcher would. */
    private fun cacheForecast(fetchedAt: Long = System.currentTimeMillis()) {
        val hour = 60 * 60 * 1000L
        val start = fetchedAt / hour * hour - 12 * hour
        val iso = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'", Locale.US)
            .apply { timeZone = TimeZone.getTimeZone("UTC") }
        val hours = 0 until 72
        val json = JSONObject()
            .put("timezone", "UTC").put("latitude", 50.0).put("longitude", 30.0)
            .put("fetchedAt", iso.format(Date(fetchedAt)))
            .put("hourly", JSONObject()
                .put("time", JSONArray(hours.map { iso.format(Date(start + it * hour)) }))
                .put("temperature_2m", JSONArray(hours.map { 10.0 + it % 24 / 2.0 }))
                .put("precipitation", JSONArray(hours.map { 0.0 }))
                .put("cloud_cover", JSONArray(hours.map { 50 })))
        context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)
            .edit().putString("cached_weather", json.toString()).commit()
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R]) // Pinning is API 26+; the default run is older
    fun `buildPreview draws the cached forecast and is null without one`() {
        assertNull(MeteogramWidgetProvider().buildPreview(context))

        cacheForecast()
        assertNotNull(MeteogramWidgetProvider().buildPreview(context))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R]) // Pinning is API 26+; the default run is older
    fun `requestPinWidget still asks the launcher without a forecast to preview`() {
        setPinSupported(true)
        assertTrue(WidgetUtils.requestPinWidget(context, weekly = false))
    }

    private fun hoursAgo(hours: Int): Long = System.currentTimeMillis() - hours * 60 * 60 * 1000L

    @Test
    fun `a forecast is outdated after twelve hours`() {
        assertFalse(WidgetUtils.isOutdated(hoursAgo(11)))
        assertNull(WidgetUtils.outdatedLabel(context, hoursAgo(11)))
        assertTrue(WidgetUtils.isOutdated(hoursAgo(13)))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R], qualifiers = "en-rGB")
    fun `outdatedTime names the weekday, and the date after six days`() {
        // Robolectric doesn't lay the parts out for the language, so only look at which come first
        fun assertStartsWith(pattern: String, time: Long) {
            val text = WidgetUtils.outdatedTime(context, time)
            assertTrue(text, text.startsWith(SimpleDateFormat(pattern, Locale.UK).format(Date(time))))
        }
        assertStartsWith("EEE", hoursAgo(25))
        assertStartsWith("dMMM", hoursAgo(7 * 24))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R])
    fun `parseFromPrefs ignores a forecast that is over`() {
        cacheForecast(fetchedAt = hoursAgo(58)) // Its last hour started an hour or less ago
        assertNotNull(WeatherDataParser.parseFromPrefs(context))
        cacheForecast(fetchedAt = hoursAgo(62))
        assertNull(WeatherDataParser.parseFromPrefs(context))
    }
}
