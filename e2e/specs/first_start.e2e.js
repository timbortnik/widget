// First start with no location available: the app asks for a city instead of showing the
// weather of a place the user never chose. Leaves the app on London for the other specs.
const { describe, it } = require('node:test');
const assert = require('node:assert/strict');
const { driver } = require('../driver');
const ids = require('../a11y_ids');

const byId = (id) => driver.$({ resourceId: id });

// The first launch on a cold CI emulator is slow, and the app gives a fix 15 s.
const READY = 60000;
// City search and the weather fetch need the network.
const NETWORK = 30000;

describe('Meteograph — first start without location', () => {
  it('asks for a city', async () => {
    await byId(ids.locationSearchField).waitForDisplayed({ timeout: READY });
    const useLocation = byId(ids.locationGpsTile);
    assert.ok(await useLocation.getAttribute('content-desc'), 'location option has no content-desc');
    const { height } = await useLocation.getSize();
    assert.ok(height >= 48 * (driver.density / 160), `location option is only ${height}px high`);
    assert.equal(await driver.count({ resourceId: ids.homeAddHourlyWidgetButton }), 0);
  });

  it('shows the forecast of the chosen city', async () => {
    await byId(ids.locationSearchField).click();
    await driver.type('London');
    const result = byId(`${ids.locationResultTilePrefix}_0`);
    await result.waitForDisplayed({ timeout: NETWORK });
    await result.click();
    const selector = byId(ids.homeLocationSelector);
    await selector.waitForDisplayed({ timeout: NETWORK });
    assert.match(await selector.getAttribute('content-desc'), /London/);
  });
});
