// E2E entry point: `npm test` runs this file with Node's built-in test runner.
const { before, after, beforeEach, afterEach } = require('node:test');
const { driver, startTest, endTest } = require('./driver');

before(() => driver.start());
after(() => driver.stop());
beforeEach((t) => startTest(t.fullName));
afterEach((t) => endTest(t.fullName, t.passed));

// Both specs share ONE Appium session = one app install/launch = ONE weather fetch
// per job (instead of one per spec). accessibility runs first; home_happy_path's
// theme switch is last.
require('./specs/accessibility.e2e.js');
require('./specs/home_happy_path.e2e.js');
