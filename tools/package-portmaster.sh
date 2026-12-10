#!/bin/bash
# Builds slaytheprincess.zip with PortMaster's release tools, which also check the port.
# Usage: PORTMASTER_NEW=DIR tools/package-portmaster.sh OUTPUT_DIR
# PORTMASTER_NEW is a checkout of PortMaster-New.
# RENPY_HANDHELD_DIR is a built checkout of renpy-handheld (default: third_party/renpy-handheld).
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "usage: PORTMASTER_NEW=DIR $0 OUTPUT_DIR" >&2
  exit 2
fi
: "${PORTMASTER_NEW:?Set PORTMASTER_NEW to a checkout of PortMaster-New}"
root=$(cd "$(dirname "$0")/.." && pwd)
mkdir -p "$1"
out=$(cd "$1" && pwd)
toolkit=$(cd "${RENPY_HANDHELD_DIR:-$root/third_party/renpy-handheld}" && pwd)

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir "$work/ports" "$work/releases"
cp -R "$PORTMASTER_NEW/tools" "$PORTMASTER_NEW/SOURCE_SETUP.txt" "$work/"
cp -R "$root/packaging/ports/slaytheprincess" "$work/ports/"

data="$work/ports/slaytheprincess/slaytheprincess"
"$toolkit/tools/assemble.sh" "$work/toolkit" 8.1.3
cp -R "$work/toolkit/licenses" "$work/toolkit/game" "$work/toolkit/converter" "$data/"
git -C "$root" describe --always --dirty > "$data/VERSION"
cp "$root/LICENSE" "$data/licenses/LICENSE.slaytheprincess.txt"
cp "$root/THIRD_PARTY_NOTICES.md" "$data/licenses/"

(
  cd "$work"
  python3 tools/build_release.py --do-check
  python3 tools/build_release.py --quick-build slaytheprincess
)
mv "$work/releases/slaytheprincess.zip" "$out/"
echo "$out/slaytheprincess.zip"
