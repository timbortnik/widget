// Lean happy-path smoke test: the app launches and its core navigation works.
// Pure black-box (adb + the device's accessibility tree) against the installed apk — no Flutter.
// Assertions target launch-stable chrome (located by resource-id), never weather
// values or chart content.
const { describe, it } = require('node:test');
const assert = require('node:assert/strict');
const { driver } = require('../driver');
const ids = require('../a11y_ids');

const byId = (id) => driver.$({ resourceId: id });

// The home (success) screen only renders once weather has loaded. On a cold CI
// emulator with no cached data that means waiting out location resolution (up to
// a 15s fallback timeout) plus the fetch + first render — so allow generous time
// and ALWAYS wait for an element before acting on it.
const READY = 60000;
// How long a presence check retries before failing; at least one UI dump always runs.
const CHECK = 2000;
// The charts render natively after the rest of the home screen; allow for that.
const CHARTS = 15000;

describe('Meteograph — home happy path', () => {
  it('launches to the home screen', async () => {
    await byId(ids.homeThemeButton).waitForDisplayed({ timeout: READY });
    await byId(ids.homeLocationSelector).waitForDisplayed({ timeout: CHECK });

    // Both meteogram charts render — located by their stable resource-ids
    // (locale-independent, unlike the content-desc label).
    await byId(ids.homeHourlyChart).waitForDisplayed({ timeout: CHARTS });
    await byId(ids.homeWeeklyChart).waitForDisplayed({ timeout: CHARTS });
  });

  it('opens the location picker from the location selector', async () => {
    const selector = byId(ids.homeLocationSelector);
    await selector.waitForDisplayed({ timeout: READY });
    await selector.click();
    await byId(ids.locationSearchField).waitForDisplayed({ timeout: 15000 });
    await byId(ids.locationGpsTile).waitForDisplayed({ timeout: CHECK });
    await driver.back(); // dismiss the sheet
  });

  it('opens the theme picker with all three options', async () => {
    const themeBtn = byId(ids.homeThemeButton);
    await themeBtn.waitForDisplayed({ timeout: READY });
    await themeBtn.click();
    await byId(ids.themeOptionLight).waitForDisplayed({ timeout: 15000 });
    await byId(ids.themeOptionSystem).waitForDisplayed({ timeout: CHECK });
    await byId(ids.themeOptionDark).waitForDisplayed({ timeout: CHECK });
    await driver.back(); // dismiss the sheet
  });

  it('switches the theme and the selected option follows', async () => {
    const themeBtn = byId(ids.homeThemeButton);
    const selectedOf = (id) => byId(id).getAttribute('selected');
    const openPicker = async () => {
      await themeBtn.waitForDisplayed({ timeout: READY });
      await themeBtn.click();
      await byId(ids.themeOptionDark).waitForDisplayed({ timeout: 15000 });
    };

    // Switch to Dark (tapping an option closes the sheet and re-themes the app —
    // the per-action screenshot captures the result, giving visual proof too).
    await openPicker();
    await byId(ids.themeOptionDark).click();

    // Reopen: Dark must now be the selected option.
    await openPicker();
    console.log('after Dark -> dark:', await selectedOf(ids.themeOptionDark),
      'light:', await selectedOf(ids.themeOptionLight));
    assert.equal(await selectedOf(ids.themeOptionDark), 'true');
    assert.equal(await selectedOf(ids.themeOptionLight), 'false');

    // Switch to Light and confirm the selection moved.
    await byId(ids.themeOptionLight).click();
    await openPicker();
    console.log('after Light -> light:', await selectedOf(ids.themeOptionLight),
      'dark:', await selectedOf(ids.themeOptionDark));
    assert.equal(await selectedOf(ids.themeOptionLight), 'true');
    assert.equal(await selectedOf(ids.themeOptionDark), 'false');

    await driver.back(); // dismiss the sheet
  });
});
