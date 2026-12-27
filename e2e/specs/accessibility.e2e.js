// Black-box ADA checks (adb + the device's accessibility tree), replacing Flutter
// meetsGuideline() tests so the harness stays Flutter-independent. Verifies two
// guidelines on the device's accessibility tree:
//   * Labeled: every interactive control exposes a non-empty content-desc.
//   * Tap target: controls are at least 48dp (Android) on both axes.
// Contrast is NOT checked here — it needs screenshot pixel-sampling (deferred).
//
// Exemptions: the two attribution links (open-meteo / github) are inline text
// links, which WCAG 2.5.8 explicitly excludes from the target-size minimum, so
// they are checked for a label but not for size.
const { describe, it, before, after } = require('node:test');
const assert = require('node:assert/strict');
const { driver } = require('../driver');
const ids = require('../a11y_ids');

const byId = (id) => driver.$({ resourceId: id });

// Cold CI emulator: the success screen only appears after weather loads (location
// has a ~15s fallback timeout + fetch + render), so wait generously.
const READY = 60000;
// The charts render natively after the rest of the home screen; allow for that.
const CHARTS = 15000;

let minTapPx;

async function assertLabeled(id) {
  const el = byId(id);
  await el.waitForDisplayed({ timeout: 15000 });
  const cd = await el.getAttribute('content-desc');
  console.log(`  labeled? ${id}: content-desc="${cd}"`);
  assert.ok(cd, `${id} has no content-desc`); // fails on null and ''
}

async function assertTapTarget(id) {
  const el = byId(id);
  await el.waitForDisplayed({ timeout: 15000 });
  const { width, height } = await el.getSize();
  console.log(`  tap-target ${id}: ${width}x${height}px (min ${minTapPx}px)`);
  assert.ok(width >= minTapPx, `${id} width ${width}px < ${minTapPx}px`);
  assert.ok(height >= minTapPx, `${id} height ${height}px < ${minTapPx}px`);
}

describe('Meteograph — accessibility (black-box)', () => {
  before(() => {
    if (!driver.density) throw new Error('Screen density unknown — cannot compute 48dp');
    minTapPx = 48 * (driver.density / 160);
  });

  describe('home screen', () => {
    before(async () => {
      await byId(ids.homeThemeButton).waitForDisplayed({ timeout: READY });
    });

    it('controls are labeled', async () => {
      await assertLabeled(ids.homeThemeButton);
      await assertLabeled(ids.homeLocationSelector);
      // The add-widget card shows because a fresh install has no widget placed.
      await assertLabeled(ids.homeAddHourlyWidgetButton);
      await assertLabeled(ids.homeAddWeeklyWidgetButton);
    });

    it('chart images are labeled (native content-desc)', async () => {
      // The charts render natively (SVG -> PNG) after the controls appear, so wait for
      // their labels rather than checking the screen as it was when the controls showed.
      await driver.$({ descriptionContains: '48-hour' }).waitForDisplayed({ timeout: CHARTS });
      await driver.$({ descriptionContains: '7-day' }).waitForDisplayed({ timeout: CHARTS });
      const hourly = await driver.count({ descriptionContains: '48-hour' });
      const weekly = await driver.count({ descriptionContains: '7-day' });
      console.log(`  charts: hourly=${hourly} weekly=${weekly}`);
    });

    it('control tap targets are >= 48dp', async () => {
      await assertTapTarget(ids.homeThemeButton);
      await assertTapTarget(ids.homeLocationSelector);
      await assertTapTarget(ids.homeAddHourlyWidgetButton);
      await assertTapTarget(ids.homeAddWeeklyWidgetButton);
    });

    // Inline links at the bottom of the page: labeled, size-exempt.
    it('attribution links are labeled', async () => {
      // Below the fold on a small screen. Scroll only when needed: on a page that
      // fits, swiping back up would pull to refresh.
      const offScreen = (await driver.count({ resourceId: ids.homeGithubLink })) === 0;
      if (offScreen) await driver.scroll('down');
      await assertLabeled(ids.homeOpenMeteoLink);
      await assertLabeled(ids.homeGithubLink);
      if (offScreen) await driver.scroll('up');
    });
  });

  describe('location picker', () => {
    before(async () => {
      await byId(ids.homeLocationSelector).waitForDisplayed({ timeout: READY });
      await byId(ids.homeLocationSelector).click();
      await byId(ids.locationGpsTile).waitForDisplayed({ timeout: 15000 });
    });
    after(async () => {
      await driver.back();
    });

    it('GPS tile is labeled and >= 48dp', async () => {
      await assertLabeled(ids.locationGpsTile);
      await assertTapTarget(ids.locationGpsTile);
    });
  });

  describe('theme picker', () => {
    before(async () => {
      await byId(ids.homeThemeButton).waitForDisplayed({ timeout: READY });
      await byId(ids.homeThemeButton).click();
      await byId(ids.themeOptionLight).waitForDisplayed({ timeout: 15000 });
    });
    after(async () => {
      await driver.back();
    });

    it('options are labeled and >= 48dp', async () => {
      for (const id of [ids.themeOptionSystem, ids.themeOptionLight, ids.themeOptionDark]) {
        await assertLabeled(id);
        await assertTapTarget(id);
      }
    });
  });
});
