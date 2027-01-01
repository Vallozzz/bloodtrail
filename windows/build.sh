#!/bin/bash
# Usage: bash windows/build.sh [test|release]   Puts shared/ and windows/ together in out/windows and builds there.
set -eo pipefail; cd "$(dirname "$0")/.."; S=out/windows; mkdir -p "$S"; rm -f "${S:?}"/*.blood
cp shared/*.blood windows/*.blood windows/package.lock assets/icon.ico "$S/"; cd "$S"
blood pkg fetch
blood check
if [ "$1" = test ]; then blood test; fi
if [ "$1" = try ]; then cp ../../tools/try_clean.blood .; mkdir -p dist; blood build bloodtrail.tryclean.main --release -o dist/tryclean.exe; rm try_clean.blood; fi
if [ "$1" = release ]; then mkdir -p dist; blood build bloodtrail.app.main --release -o dist/BloodTrail.exe; blood build bloodtrail.cli.main --release -o dist/bt.exe; fi
