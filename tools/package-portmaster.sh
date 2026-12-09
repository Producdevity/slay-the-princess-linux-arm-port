#!/bin/bash
# Builds the PortMaster port folder (the layout a ports/slaytheprincess pull request uses)
# and an installable slaytheprincess.zip. No game data is included.
# Usage: tools/package-portmaster.sh OUTPUT_DIR
# RENPY_ASTC_DIR is a built checkout of renpy-astc (default: ../../Tooling/renpy-astc).
set -euo pipefail

if [ $# -ne 1 ]; then
    echo "usage: $0 OUTPUT_DIR" >&2
    exit 2
fi
root=$(cd "$(dirname "$0")/.." && pwd)
mkdir -p "$1"
out=$(cd "$1" && pwd)
src="$root/packaging/ports/slaytheprincess"
toolkit=$(cd "${RENPY_ASTC_DIR:-$root/../../Tooling/renpy-astc}" && pwd)
port="$out/slaytheprincess"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
rm -rf "$port" "$out/slaytheprincess.zip"
cp -R "$src" "$port"
# PortMaster ships scripts without the executable bit; the launcher sets it at run time.
chmod 644 "$port/Slay the Princess.sh"
"$toolkit/tools/assemble.sh" "$work/toolkit" 8.1.3
cp -R "$work/toolkit/licenses" "$work/toolkit/game" "$work/toolkit/converter" "$port/slaytheprincess/"
{ git -C "$root" describe --always --dirty 2>/dev/null || echo unknown; } > "$port/slaytheprincess/VERSION"
cp "$root/LICENSE" "$port/slaytheprincess/licenses/LICENSE.slaytheprincess.txt"
cp "$root/THIRD_PARTY_NOTICES.md" "$port/slaytheprincess/licenses/"

# PortMaster's release zips keep the launcher at the root and move the catalogue
# files into the port folder, with the README renamed after the port.
stage="$work/stage"
mkdir "$stage"
cp "$port/Slay the Princess.sh" "$stage/"
cp -R "$port/slaytheprincess" "$stage/slaytheprincess"
cp "$port/port.json" "$port/gameinfo.xml" "$stage/slaytheprincess/"
for image in screenshot.jpg cover.jpg; do
    [ ! -f "$port/$image" ] || cp "$port/$image" "$stage/slaytheprincess/"
done
cp "$port/README.md" "$stage/slaytheprincess/slaytheprincess.md"
(cd "$stage" && COPYFILE_DISABLE=1 zip -qrX9 "$out/slaytheprincess.zip" "Slay the Princess.sh" slaytheprincess)
echo "$port"
echo "$out/slaytheprincess.zip"
