// Minimal W3C WebDriver client for the Appium server: just the commands the specs use.
// Node's built-in fetch speaks the protocol directly, so the harness needs no npm client
// (it replaced WebdriverIO, which brought ~280 packages for these few calls).
// Protocol: https://www.w3.org/TR/webdriver2/ (Appium adds the '-android uiautomator' locator).

// Every request is bounded, so a stuck Appium fails the run instead of hanging the job.
// Session creation installs and launches the apk, which is the slowest call on a cold emulator.
const REQUEST_TIMEOUT_MS = 5 * 60 * 1000;
const POLL_INTERVAL_MS = 250;

// The W3C key under which an element reference is returned.
const ELEMENT_KEY = 'element-6066-11e4-a52e-4f735466cecf';

class WebDriverError extends Error {
  constructor(method, path, error, message) {
    super(`${method} ${path} -> ${error}: ${message}`);
    this.error = error; // W3C error code, e.g. 'no such element'
  }
}

const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

class Driver {
  // onAction(name) runs after each user action (click, back), e.g. to take a screenshot.
  constructor({ url, capabilities, onAction = async () => {} }) {
    this.url = url.replace(/\/$/, '');
    this.requested = capabilities;
    this.onAction = onAction;
    this.sessionId = null;
    this.capabilities = null; // as returned by the server (includes device details)
  }

  async request(method, path, body) {
    const response = await fetch(`${this.url}${path}`, {
      method,
      headers: { 'Content-Type': 'application/json' },
      body: body === undefined ? undefined : JSON.stringify(body),
      signal: AbortSignal.timeout(REQUEST_TIMEOUT_MS),
    });
    const text = await response.text();
    let value;
    try {
      ({ value } = JSON.parse(text));
    } catch {
      throw new WebDriverError(method, path, `HTTP ${response.status}`, text.slice(0, 500));
    }
    if (!response.ok) {
      throw new WebDriverError(method, path, value?.error ?? `HTTP ${response.status}`, value?.message);
    }
    return value;
  }

  session(path) {
    if (!this.sessionId) throw new Error('No WebDriver session: call start() first');
    return `/session/${this.sessionId}${path}`;
  }

  async start() {
    const value = await this.request('POST', '/session', {
      capabilities: { alwaysMatch: this.requested, firstMatch: [{}] },
    });
    this.sessionId = value.sessionId;
    this.capabilities = value.capabilities;
  }

  async stop() {
    if (!this.sessionId) return;
    try {
      await this.request('DELETE', this.session(''));
    } finally {
      this.sessionId = null;
    }
  }

  // An element located by a UiAutomator selector, e.g. 'new UiSelector().resourceId("x")'.
  // It is looked up afresh on every call, so it never goes stale when the UI re-renders.
  $(uiSelector) {
    return new Element(this, uiSelector);
  }

  // Number of elements currently matching a UiAutomator selector.
  async count(uiSelector) {
    const found = await this.request('POST', this.session('/elements'), {
      using: '-android uiautomator',
      value: uiSelector,
    });
    return found.length;
  }

  async back() {
    await this.request('POST', this.session('/back'), {});
    await this.onAction('back');
  }

  // PNG bytes of the current screen.
  async screenshot() {
    return Buffer.from(await this.request('GET', this.session('/screenshot')), 'base64');
  }

  // The UiAutomator2 view hierarchy as XML.
  async pageSource() {
    return this.request('GET', this.session('/source'));
  }
}

class Element {
  constructor(driver, uiSelector) {
    this.driver = driver;
    this.uiSelector = uiSelector;
  }

  toString() {
    return this.uiSelector;
  }

  // The element's current reference, or null if nothing matches.
  async find() {
    try {
      const found = await this.driver.request('POST', this.driver.session('/element'), {
        using: '-android uiautomator',
        value: this.uiSelector,
      });
      return found[ELEMENT_KEY];
    } catch (e) {
      if (e.error === 'no such element') return null;
      throw e;
    }
  }

  async elementPath(suffix) {
    const id = await this.find();
    if (!id) throw new Error(`No element matches ${this}`);
    return this.driver.session(`/element/${id}${suffix}`);
  }

  async isDisplayed() {
    const id = await this.find();
    if (!id) return false;
    try {
      return await this.driver.request('GET', this.driver.session(`/element/${id}/displayed`));
    } catch (e) {
      // Re-rendered between lookup and query: treat as not displayed and poll again.
      if (e.error === 'stale element reference') return false;
      throw e;
    }
  }

  async waitUntil(condition, what, timeout) {
    const deadline = Date.now() + timeout;
    while (!(await condition())) {
      if (Date.now() >= deadline) throw new Error(`${this} still not ${what} after ${timeout}ms`);
      await sleep(POLL_INTERVAL_MS);
    }
  }

  async waitForExist({ timeout }) {
    await this.waitUntil(async () => (await this.find()) !== null, 'existing', timeout);
  }

  async waitForDisplayed({ timeout }) {
    await this.waitUntil(() => this.isDisplayed(), 'displayed', timeout);
  }

  async click() {
    await this.driver.request('POST', await this.elementPath('/click'), {});
    await this.driver.onAction('click');
  }

  // Attribute value as a string ('true'/'false' for booleans), or null if absent.
  async getAttribute(name) {
    return this.driver.request('GET', await this.elementPath(`/attribute/${encodeURIComponent(name)}`));
  }

  // Size in device pixels.
  async getSize() {
    const { width, height } = await this.driver.request('GET', await this.elementPath('/rect'));
    return { width, height };
  }
}

module.exports = { Driver };
