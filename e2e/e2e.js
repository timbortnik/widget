// E2E entry point, run with Node's built-in test runner (see run-ci.sh / README).
const { before, beforeEach, afterEach } = require('node:test');
const { driver, startTest, endTest } = require('./driver');

before(() => driver.start());
beforeEach((t) => startTest(t.fullName));
afterEach((t) => endTest(t.fullName, t.passed));

// All specs share ONE app install/launch = ONE weather fetch per job (instead of one
// per spec). first_start chooses the city the others need; home_happy_path's theme
// switch is last.
require('./specs/first_start.e2e.js');
require('./specs/accessibility.e2e.js');
require('./specs/home_happy_path.e2e.js');
