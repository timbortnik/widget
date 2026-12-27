// Drives the device with adb alone, no Appium: `uiautomator dump` reads the accessibility
// tree (resource-id, content-desc, selected, bounds), `input` taps and presses keys, and
// `screencap` takes screenshots. Specs locate elements by { resourceId } (exact) or
// { descriptionContains } (substring of content-desc).
//
// A dump takes ~2 s (uiautomator start-up + 1 s of UI idle), so the last one is kept as a
// snapshot: every tap or back discards it, and a wait that misses re-dumps on each poll.
// Reads in between (labels, sizes, `selected`, counts) all come from one dump.
const { execFile } = require('node:child_process');
const { promisify } = require('node:util');

const run = promisify(execFile);

// Every adb call is bounded, so a stuck device fails the run instead of hanging the job.
// Installing the apk is the slowest call on a cold emulator.
const COMMAND_TIMEOUT_MS = 3 * 60 * 1000;
const POLL_INTERVAL_MS = 250;
const DUMP_FILE = '/data/local/tmp/e2e-ui.xml';

const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

async function adb(args, { binary = false } = {}) {
  const { stdout } = await run('adb', args, {
    encoding: binary ? 'buffer' : 'utf8',
    maxBuffer: 64 * 1024 * 1024,
    timeout: COMMAND_TIMEOUT_MS,
  });
  return stdout;
}

// `uiautomator dump` waits for the UI to go idle first and fails ("could not get idle
// state") while it keeps changing, e.g. during the loading spinner. Waits retry on this.
class DumpError extends Error {}

const XML_ENTITIES = new Map([['lt', '<'], ['gt', '>'], ['amp', '&'], ['quot', '"'], ['apos', "'"]]);

function unescapeXml(value) {
  return value.replace(/&(#x[0-9a-f]+|#[0-9]+|[a-z]+);/gi, (entity, name) => {
    if (name.startsWith('#x') || name.startsWith('#X')) return String.fromCodePoint(parseInt(name.slice(2), 16));
    if (name.startsWith('#')) return String.fromCodePoint(parseInt(name.slice(1), 10));
    return XML_ENTITIES.get(name) ?? entity;
  });
}

// Each <node> of the dump as a Map of its attributes.
function parseNodes(xml) {
  const nodes = [];
  for (const [, attributes] of xml.matchAll(/<node((?:\s+[\w:-]+="[^"]*")*)\s*\/?>/g)) {
    const node = new Map();
    for (const [, name, value] of attributes.matchAll(/([\w:-]+)="([^"]*)"/g)) {
      node.set(name, unescapeXml(value));
    }
    nodes.push(node);
  }
  return nodes;
}

// On-screen bounds in device pixels, from bounds="[left,top][right,bottom]".
function boundsOf(node) {
  const m = /^\[(-?\d+),(-?\d+)\]\[(-?\d+),(-?\d+)\]$/.exec(node.get('bounds') || '');
  if (!m) throw new Error(`Node has no bounds: ${node.get('bounds')}`);
  const [left, top, right, bottom] = m.slice(1).map(Number);
  return { left, top, width: right - left, height: bottom - top };
}

// The dump lists only nodes visible to the user; a zero-area node is not on screen either.
function isDisplayed(node) {
  const { width, height } = boundsOf(node);
  return width > 0 && height > 0;
}

const SELECTOR_KEYS = ['resourceId', 'descriptionContains'];

function matches(node, selector) {
  return (
    (selector.resourceId === undefined || node.get('resource-id') === selector.resourceId) &&
    (selector.descriptionContains === undefined ||
      (node.get('content-desc') || '').includes(selector.descriptionContains))
  );
}

class Device {
  // onAction(name) runs after each user action (click, back), e.g. to take a screenshot.
  constructor({ appPath, appPackage, appActivity, onAction }) {
    this.appPath = appPath;
    this.appPackage = appPackage;
    this.appActivity = appActivity;
    this.onAction = onAction;
    this.density = null; // dpi, read in start()
    this.snapshot = null; // parsed nodes of the last dump; null after any tap/back
  }

  // Fresh install with runtime permissions granted, then launch. The app is never given a
  // location, so every run starts at the city search instead of depending on a fix.
  // Blocked per app with appops: denying permission needs a tap in the system dialog, and
  // switching the device's location off brings up a Google Play services dialog.
  async start() {
    // The specs match English labels ("48-hour", "7-day"); fail clearly on another locale.
    const locale =
      (await adb(['shell', 'getprop', 'persist.sys.locale'])).trim() ||
      (await adb(['shell', 'getprop', 'ro.product.locale'])).trim();
    if (!/^en([-_]|$)/.test(locale)) throw new Error(`Device locale is "${locale}"; the specs need English`);

    const installed = (await adb(['shell', 'pm', 'list', 'packages', this.appPackage]))
      .split(/\r?\n/)
      .includes(`package:${this.appPackage}`);
    if (installed) await adb(['uninstall', this.appPackage]);
    const install = await adb(['install', '-g', this.appPath]);
    if (!install.includes('Success')) throw new Error(`Install failed:\n${install}`);

    await adb(['shell', 'appops', 'set', '--uid', this.appPackage, 'COARSE_LOCATION', 'ignore']);

    const density = await adb(['shell', 'wm', 'density']);
    const dpi = /Override density: (\d+)/.exec(density) || /Physical density: (\d+)/.exec(density);
    if (!dpi) throw new Error(`Cannot read screen density from "wm density":\n${density}`);
    this.density = Number(dpi[1]);

    const launch = await adb(['shell', 'am', 'start', '-W', '-n', `${this.appPackage}/${this.appActivity}`]);
    if (!/Status: ok/.test(launch)) throw new Error(`Launch failed:\n${launch}`);
  }

  // The accessibility tree as uiautomator XML. The file is removed first, so a failed
  // dump can never return the previous screen's tree.
  async dump() {
    const out = await adb(['shell', `rm -f ${DUMP_FILE}; uiautomator dump ${DUMP_FILE}; cat ${DUMP_FILE}; true`]);
    const start = out.indexOf('<?xml');
    const end = out.lastIndexOf('</hierarchy>');
    if (start < 0 || end < 0) throw new DumpError(`uiautomator dump failed: ${out.trim().slice(0, 500)}`);
    return out.slice(start, end + '</hierarchy>'.length);
  }

  // On-screen nodes matching a selector, in document order: from the snapshot, or from a
  // new dump if there is none or `fresh` is set.
  async find(selector, { fresh = false } = {}) {
    if (fresh || !this.snapshot) {
      this.snapshot = null; // a failed dump must not leave an older screen behind
      this.snapshot = parseNodes(await this.dump());
    }
    return this.snapshot.filter((node) => isDisplayed(node) && matches(node, selector));
  }

  async tap(x, y) {
    this.snapshot = null;
    await adb(['shell', 'input', 'tap', String(x), String(y)]);
  }

  $(selector) {
    return new Element(this, selector);
  }

  async count(selector) {
    return (await this.find(selector)).length;
  }

  async back() {
    this.snapshot = null;
    await adb(['shell', 'input', 'keyevent', 'KEYCODE_BACK']);
    await this.onAction('back');
  }

  // Types into the focused field. Letters and digits only: `input text` runs in the
  // device shell, where anything else would need escaping.
  async type(text) {
    if (!/^[a-z0-9]+$/i.test(text)) throw new Error(`Cannot type "${text}"`);
    this.snapshot = null;
    await adb(['shell', 'input', 'text', text]);
    await this.onAction('type');
  }

  // Swipes half a screen: 'down' brings content from below into view, 'up' the reverse.
  async scroll(direction) {
    this.snapshot = null;
    const size = await adb(['shell', 'wm', 'size']);
    const match = /Override size: (\d+)x(\d+)/.exec(size) || /Physical size: (\d+)x(\d+)/.exec(size);
    if (!match) throw new Error(`Cannot read screen size from "wm size":\n${size}`);
    const x = Math.round(Number(match[1]) / 2);
    const low = Math.round(Number(match[2]) * 0.75);
    const high = Math.round(Number(match[2]) * 0.25);
    const [from, to] = direction === 'down' ? [low, high] : [high, low];
    await adb(['shell', 'input', 'swipe', x, from, x, to, 300].map(String));
    await this.onAction(`scroll_${direction}`);
  }

  // PNG bytes of the current screen.
  async screenshot() {
    return adb(['exec-out', 'screencap', '-p'], { binary: true });
  }

  async pageSource() {
    return this.dump();
  }
}

class Element {
  constructor(device, selector) {
    const unknown = Object.keys(selector).filter((key) => !SELECTOR_KEYS.includes(key));
    if (unknown.length) throw new Error(`Unknown selector keys: ${unknown.join(', ')}`);
    this.device = device;
    this.selector = selector;
  }

  toString() {
    return JSON.stringify(this.selector);
  }

  // The first matching on-screen node (from the snapshot, see top of file).
  async node() {
    const [node] = await this.device.find(this.selector);
    if (!node) throw new Error(`No element on screen matches ${this}`);
    return node;
  }

  // Checks the snapshot first; every further poll takes a new dump.
  async waitForDisplayed({ timeout }) {
    const deadline = Date.now() + timeout;
    let lastDumpError = null;
    for (let fresh = false; ; fresh = true) {
      try {
        if ((await this.device.find(this.selector, { fresh })).length) return;
      } catch (e) {
        if (!(e instanceof DumpError)) throw e;
        lastDumpError = e;
      }
      if (Date.now() >= deadline) {
        const cause = lastDumpError ? ` (last dump: ${lastDumpError.message})` : '';
        throw new Error(`${this} still not displayed after ${timeout}ms${cause}`);
      }
      await sleep(POLL_INTERVAL_MS);
    }
  }

  async click() {
    const { left, top, width, height } = boundsOf(await this.node());
    await this.device.tap(Math.round(left + width / 2), Math.round(top + height / 2));
    await this.device.onAction('click');
  }

  // Attribute value as uiautomator reports it ('true'/'false' for booleans), or null if absent.
  async getAttribute(name) {
    return (await this.node()).get(name) ?? null;
  }

  // Size in device pixels.
  async getSize() {
    const { width, height } = boundsOf(await this.node());
    return { width, height };
  }
}

module.exports = { Device };
