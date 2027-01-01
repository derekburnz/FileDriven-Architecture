#!/usr/bin/env bash
# This project's own gate: the checks that say the thing it makes is sound. tools/prepush.sh runs it after the
# library checks, and CI runs the same through prepush.sh --ci.
#
# Replace the line below the marker with your real checks: tests, a build, a lint, a spell check, a render.
# Each must exit non-zero when something is wrong and print what to fix. Keep it fast enough to run before every
# push; when it grows slow, keep a quick set here and run the full set on a schedule (library/_shared/rules.md
# section 4).
set -euo pipefail
cd "$(dirname "$0")/.."

# -- your checks start here --
echo "project gate: no checks yet (tools/check.sh)"
