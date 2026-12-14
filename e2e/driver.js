// The one Appium session the specs share, configured for the app under test, plus the
// screenshots and UI tree saved to artifacts/ (uploaded as a CI artifact every run).
const fs = require('fs');
const path = require('path');
const { Driver } = require('./webdriver');

const ARTIFACTS = path.resolve(__dirname, 'artifacts');

// The test consumes a PREBUILT apk by path — it has no knowledge of Flutter and
// does not build anything. Override with APP_PATH to point at any apk.
const APP_PATH =
  process.env.APP_PATH ||
  path.resolve(__dirname, '../build/app/outputs/flutter-apk/app-debug.apk');

// Expect an Appium server already running on this address (started by run-ci.sh /
// `npm run appium`). Appium's default base path is '/' (since 2.0).
const APPIUM_URL = `http://${process.env.APPIUM_HOST || '127.0.0.1'}:${process.env.APPIUM_PORT || 4723}`;

// Test names become file names: anything but [a-z0-9] turns into '_', so no path
// separator or '..' can reach path.join.
const fileLabel = (name, maxLength) => name.replace(/[^a-z0-9]+/gi, '_').slice(0, maxLength);

// Sequential screenshot counter + current test label.
let shotSeq = 0;
let currentTest = 'session';

async function saveScreenshot(fileName, context) {
  fs.mkdirSync(ARTIFACTS, { recursive: true });
  try {
    fs.writeFileSync(path.join(ARTIFACTS, fileName), await driver.screenshot());
  } catch (e) {
    console.log(`${context}: screenshot failed:`, e.message);
  }
}

const driver = new Driver({
  url: APPIUM_URL,
  capabilities: {
    platformName: 'Android',
    'appium:automationName': 'UiAutomator2',
    'appium:appPackage': 'org.bortnik.meteogram',
    'appium:appActivity': 'org.bortnik.meteogram.MainActivity',
    'appium:app': APP_PATH,
    // Auto-grant manifest permissions so the runtime location dialog never
    // blocks the run (the happy path stays off the GPS branch anyway).
    'appium:autoGrantPermissions': true,
    // Pin locale so content-desc labels match app_en.arb.
    'appium:language': 'en',
    'appium:locale': 'US',
    'appium:disableWindowAnimation': true,
    'appium:newCommandTimeout': 180,
    'appium:fullReset': false,
    'appium:noReset': false,
    // Always install the apk under test, even if a same-version package is
    // already present — otherwise a rebuilt apk (unchanged version) is skipped.
    'appium:enforceAppInstall': true,
  },
  // Screenshot after each user action (tap / back), i.e. each step, so the
  // artifacts show the flow progressing, not just end-of-test states.
  onAction: async (action) => {
    shotSeq += 1;
    const seq = String(shotSeq).padStart(3, '0');
    await saveScreenshot(`${seq}_${currentTest}_${action}.png`, 'onAction');
  },
});

function startTest(name) {
  currentTest = fileLabel(name, 80);
}

// Screenshot after EVERY test (pass or fail) so every run has visual artifacts;
// additionally dump the UiAutomator2 page source on failure (bulky, only useful
// for debugging).
async function endTest(name, passed) {
  const base = fileLabel(name, 120);
  await saveScreenshot(`${base}.png`, 'endTest');
  if (passed) return;
  try {
    fs.writeFileSync(path.join(ARTIFACTS, `${base}.xml`), await driver.pageSource());
  } catch (e) {
    console.log('endTest: page source failed:', e.message);
  }
}

module.exports = { driver, startTest, endTest };
