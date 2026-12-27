# E2E UI tests (adb + uiautomator)

Black-box UI tests that drive the **installed APK** on an Android emulator/device.
The harness is plain Node.js with **no Flutter dependency** and **no npm
dependencies**: specs run on Node's built-in test runner (`node:test`), and `adb.js`
drives the device with `adb` alone. It reads the Android accessibility tree with
`uiautomator dump` (`resource-id` / `content-desc` / `selected` / `bounds`, which the
app populates via Flutter `Semantics`, see `lib/a11y_ids.dart`), taps with
`input tap`, and takes screenshots with `screencap`.

## Prerequisites

- Node ≥ 22.3 and `adb` on `PATH`
- An Android emulator or device, **API ≥ 30**, **x86_64** (matches `make debug`),
  English locale (the specs match English labels)
- A debug APK for that ABI — from the repo root:
  ```bash
  make debug   # -> build/app/outputs/flutter-apk/app-debug.apk  (needs JDK 17)
  ```

## Run locally

With the emulator booted and the apk built:

```bash
bash e2e/run-ci.sh            # what CI runs: logcat to e2e/logcat.txt, specs
# or just the specs:
cd e2e && node --test-reporter=spec e2e.js
```

The app is uninstalled and reinstalled at the start of every run. Test a different
build with `APP_PATH=/abs/path/to.apk`; with several devices attached, pick one with
`ANDROID_SERIAL`.

## Specs

`e2e.js` is the entry point: it installs and launches the app once (`driver.js`:
app under test, screenshots into `artifacts/`) and runs all specs against it, so
weather is fetched once per run.

- `specs/first_start.e2e.js` — no location available: the city search opens by itself, closing it
  asks for a city, choosing one shows its forecast. Runs first; the others need the city.
- `specs/home_happy_path.e2e.js` — launch + core navigation (location/theme sheets).
- `specs/accessibility.e2e.js` — black-box ADA: every control exposes a
  `content-desc` and is ≥ 48dp. Inline attribution links are size-exempt
  (WCAG 2.5.8 inline-text exception). Contrast is **not** covered black-box (deferred).

## Notes

- **Locators:** `{ resourceId }` (exact) or `{ descriptionContains }` (substring of
  `content-desc`). An element counts as displayed when the dump lists it with a
  non-empty on-screen area.
- **Speed:** a dump takes ~2 s, so the last one is reused until the next tap or
  back; a wait that misses re-dumps on every poll. Reads between two actions
  (labels, sizes, `selected`, counts) cost no extra dump, but they see the screen
  as of that dump: wait for anything that renders later (e.g. the charts, drawn
  natively after the controls) instead of reading it right away.
- **Charts** are plain Flutter `Image` widgets (PNG rasterized natively), so a
  normal `Semantics` reaches them: they carry both a `resource-id`
  (`homeHourlyChart` / `homeWeeklyChart`) and a localized `content-desc` label
  (`{ descriptionContains: '48-hour' }` / `'7-day'`). Locate by either.
- Flutter text surfaces as `content-desc`, not the `text` attribute — locate by
  `resourceId` or `descriptionContains`, never by text.
- `uiautomator dump` waits for the UI to go idle and fails while it keeps changing
  (e.g. the loading spinner); waits retry until their timeout.
- CI: `.github/workflows/e2e.yml` (PR + push to main + manual) builds the x86_64 APK,
  then runs `run-ci.sh` on a KVM-accelerated emulator and uploads `artifacts/` and
  `logcat.txt`.
