#!/usr/bin/env bash
# CI entrypoint for the E2E specs: record the device log, feed a GPS fix, run the specs
# against the booted emulator. Kept as a file rather than an inline `script:` because
# android-emulator-runner mangles multi-line inline shell.
set -o pipefail
cd "$(dirname "$0")" || exit 1

# Device log for the whole run, uploaded as the logcat.txt CI artifact.
adb logcat -c || true
adb logcat -v threadtime > logcat.txt 2>&1 &
logcat_pid=$!

# Feed the emulator a GPS fix so the app's location resolves immediately instead
# of waiting out its ~15s fallback timeout — keeps the success screen quick in CI.
adb emu geo fix -0.1278 51.5074 >/dev/null 2>&1 || true

node --test-reporter=spec e2e.js
status=$?

kill "$logcat_pid" >/dev/null 2>&1 || true
exit "$status"
