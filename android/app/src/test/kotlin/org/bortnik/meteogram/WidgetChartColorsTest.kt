package org.bortnik.meteogram

import android.content.Context
import android.os.Build
import androidx.test.core.app.ApplicationProvider
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotEquals
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

/**
 * Tests the single point where a chart palette is chosen: the stored scheme
 * must win over Material You, and the default must leave that path alone.
 */
@RunWith(RobolectricTestRunner::class)
class WidgetChartColorsTest {

    private lateinit var context: Context

    @Before
    fun setUp() {
        context = ApplicationProvider.getApplicationContext()
        prefs().edit().clear().commit()
    }

    private fun prefs() =
        context.getSharedPreferences(WidgetUtils.PREFS_NAME, Context.MODE_PRIVATE)

    private fun setScheme(id: String?) {
        prefs().edit().apply {
            if (id == null) remove(WidgetUtils.KEY_COLOR_SCHEME)
            else putString(WidgetUtils.KEY_COLOR_SCHEME, id)
        }.commit()
    }

    @Test
    fun `absent scheme falls back to Thermal`() {
        // New installs, and users who never opened the scheme picker.
        assertEquals(ChartSchemes.thermalLight, WidgetChartColors.get(context, isLight = true))
        assertEquals(ChartSchemes.thermalDark, WidgetChartColors.get(context, isLight = false))
    }

    @Test
    fun `Material You scheme keeps the dynamic path`() {
        // Robolectric reports no Material You colours, so that path yields the
        // base presets here. The literal pins what older versions saved.
        setScheme("default")

        assertEquals(SvgChartColors.light, WidgetChartColors.get(context, isLight = true))
        assertEquals(SvgChartColors.dark, WidgetChartColors.get(context, isLight = false))
    }

    @Test
    fun `thermal scheme is applied for both themes`() {
        setScheme(ChartSchemes.THERMAL)

        assertEquals(ChartSchemes.thermalLight, WidgetChartColors.get(context, isLight = true))
        assertEquals(ChartSchemes.thermalDark, WidgetChartColors.get(context, isLight = false))
    }

    @Test
    fun `high-contrast scheme is applied for both themes`() {
        setScheme(ChartSchemes.CONTRAST)

        assertEquals(ChartSchemes.contrastLight, WidgetChartColors.get(context, isLight = true))
        assertEquals(ChartSchemes.contrastDark, WidgetChartColors.get(context, isLight = false))
    }

    @Test
    fun `unknown scheme id falls back instead of failing`() {
        setScheme("scheme-from-a-newer-version")

        assertEquals(ChartSchemes.thermalLight, WidgetChartColors.get(context, isLight = true))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R])
    fun `fixed schemes apply below Android 12 too`() {
        // minSdk is 30: these users have no Material You, but the fixed
        // palettes are resolved before that SDK guard and must still apply.
        setScheme(ChartSchemes.THERMAL)
        assertEquals(ChartSchemes.thermalLight, WidgetChartColors.get(context, isLight = true))
        assertEquals(ChartSchemes.thermalDark, WidgetChartColors.get(context, isLight = false))

        setScheme(ChartSchemes.CONTRAST)
        assertEquals(ChartSchemes.contrastLight, WidgetChartColors.get(context, isLight = true))
    }

    @Test
    @Config(sdk = [Build.VERSION_CODES.R])
    fun `Material You scheme below Android 12 uses the built-in presets`() {
        setScheme(ChartSchemes.MATERIAL_YOU)
        assertEquals(SvgChartColors.light, WidgetChartColors.get(context, isLight = true))
        assertEquals(SvgChartColors.dark, WidgetChartColors.get(context, isLight = false))
    }

    @Test
    fun `switching to Material You restores the presets`() {
        setScheme(ChartSchemes.CONTRAST)
        assertNotEquals(SvgChartColors.light, WidgetChartColors.get(context, isLight = true))

        setScheme(ChartSchemes.MATERIAL_YOU)
        assertEquals(SvgChartColors.light, WidgetChartColors.get(context, isLight = true))
    }
}
