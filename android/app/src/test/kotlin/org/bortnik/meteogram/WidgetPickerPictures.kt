package org.bortnik.meteogram

import android.graphics.Bitmap
import android.graphics.Canvas
import android.os.Build
import com.caverock.androidsvg.SVG
import java.io.File
import java.util.Locale
import java.util.TimeZone
import kotlin.math.PI
import kotlin.math.cos
import kotlin.math.exp
import kotlin.math.sin
import org.junit.Assume.assumeTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import org.robolectric.annotation.GraphicsMode

/**
 * Draws the pictures the launcher's widget picker shows (`widget_preview_hourly.webp` and `widget_preview_weekly.webp`)
 * from made-up weather, with the same code as the real widgets. Not a test: it only runs
 * for `make widget-pictures`, needed when the default colours or the chart change.
 */
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [Build.VERSION_CODES.R])
@GraphicsMode(GraphicsMode.Mode.NATIVE)
class WidgetPickerPictures {
    @Test
    fun draw() {
        val resDir = System.getenv("WIDGET_PICTURES_RES_DIR")
        assumeTrue("Only for `make widget-pictures`", resDir != null)
        TimeZone.setDefault(TimeZone.getTimeZone("UTC"))

        for (isLight in listOf(true, false)) {
            val dir = File(resDir, if (isLight) "drawable-xxhdpi" else "drawable-night-xxhdpi")
            dir.mkdirs()
            draw(
                File(dir, "widget_preview_hourly.webp"), isLight,
                WeatherConstants.PAST_HOURS, WeatherConstants.DISPLAY_RANGE_HOURS,
                labelStepHours = 12, TimeLabelFormat.HOUR
            )
            draw(
                File(dir, "widget_preview_weekly.webp"), isLight,
                WeatherConstants.WEEKLY_PAST_HOURS, WeatherConstants.WEEKLY_RANGE_HOURS,
                labelStepHours = 24, TimeLabelFormat.WEEKDAY
            )
        }
    }

    private fun draw(
        file: File, isLight: Boolean, pastHours: Int, totalHours: Int,
        labelStepHours: Int, labelFormat: TimeLabelFormat
    ) {
        val svg = SVG.getFromString(
            SvgChartGenerator().generate(
                data = (0 until totalHours).map { sampleHour(it - pastHours) },
                nowIndex = pastHours,
                latitude = 50.0,
                longitude = 0.0,
                colors = ChartSchemes.palette(ChartSchemes.THERMAL, isLight)!!,
                width = WIDTH.toDouble(),
                height = HEIGHT.toDouble(),
                locale = Locale.ENGLISH,
                labelStepHours = labelStepHours,
                labelFormat = labelFormat
            )
        )
        svg.documentWidth = WIDTH.toFloat()
        svg.documentHeight = HEIGHT.toFloat()
        val bitmap = Bitmap.createBitmap(WIDTH, HEIGHT, Bitmap.Config.ARGB_8888)
        svg.renderToCanvas(Canvas(bitmap))
        file.outputStream().use { bitmap.compress(Bitmap.CompressFormat.WEBP_LOSSY, 90, it) }
    }

    /**
     * Weather [offset] hours from "now", a Monday in May at 9:00. Each day has its own
     * warmth and clouds, and slow waves of unrelated length keep the curve from looking
     * computed.
     */
    private fun sampleHour(offset: Int): HourlyData {
        val hour = offset + NOW_HOUR
        val hourOfDay = hour.mod(24)
        val wetness = SHOWERS.sumOf { (centre, mm) -> mm * exp(-(offset - centre) * (offset - centre) / 7.0) }
        val rain = wetness * (1 + 0.35 * sin(offset * 2.4))
        val clouds = 35 + 30 * sin(offset / 5.3 + 1) + 15 * sin(offset / 2.1) + wetness * 40
        // Coolest at 5:00, warmest at 16:00; clouds flatten the day.
        val daily = -cos(((hourOfDay - 5).mod(24) / 11.0).let { if (it <= 1) it else 1 + (it - 1) * 11 / 13 } * PI)
        val swing = 5.0 - clouds.coerceIn(0.0, 100.0) * 0.025
        val drift = 2.2 * sin(hour * 0.079) + 0.6 * sin(offset / 3.7) + 0.4 * sin(offset / 1.7)
        return HourlyData(
            time = NOW_MS + offset * 3_600_000L,
            temperature = 13 + daily * swing + drift - wetness * 0.7,
            precipitation = if (rain < 0.12) 0.0 else rain,
            cloudCover = clouds.toInt().coerceIn(0, 100)
        )
    }

    private companion object {
        // The add dialog's preview proportions (350 x 218 dp), at xxhdpi.
        const val WIDTH = 1050
        const val HEIGHT = 654
        const val NOW_HOUR = 9
        const val NOW_MS = 1_778_490_000_000L // Mon 2026-05-11 09:00 UTC

        /** Hours from "now" to the middle of each shower, and its peak in mm. */
        val SHOWERS = listOf(20.0 to 1.4, 25.0 to 0.6, 66.0 to 2.2, 73.0 to 1.0, 138.0 to 0.8)
    }
}
