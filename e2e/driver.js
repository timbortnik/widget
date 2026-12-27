// The device the specs drive, set up for the app under test, plus the screenshots and
// UI tree saved to artifacts/ (uploaded as a CI artifact every run).
const fs = require('fs');
const path = require('path');
const { Device } = require('./adb');

const ARTIFACTS = path.resolve(__dirname, 'artifacts');

// The test consumes a PREBUILT apk by path — it has no knowledge of Flutter and
// does not build anything. Override with APP_PATH to point at any apk.
const APP_PATH =
  process.env.APP_PATH ||
  path.resolve(__dirname, '../build/app/outputs/flutter-apk/app-debug.apk');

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

// start() reinstalls the apk (fresh app data) with runtime permissions
// granted but no location, so no system dialog blocks the run and first_start.e2e.js
// chooses the city.
// adb targets the only connected device, or $ANDROID_SERIAL.
const driver = new Device({
  appPath: APP_PATH,
  appPackage: 'org.bortnik.meteogram',
  appActivity: 'org.bortnik.meteogram.MainActivity',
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
// additionally save the uiautomator UI tree on failure (bulky, only useful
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
