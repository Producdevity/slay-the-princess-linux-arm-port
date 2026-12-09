#!/usr/bin/env bash
# Packages the port and copies it to a muOS device over SSH.
# Usage: scripts/deploy-muos.sh [ssh-host]   (default: SLAY_DEPLOY_HOST or muos_35-h)
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

host="${1:-${SLAY_DEPLOY_HOST:-muos_35-h}}"

remote_root="$(ssh "$host" '
set -e
for root in /mnt/mmc /mnt/sdcard; do
  if [ -d "$root/ROMS/Ports" ] && [ -d "$root/ports" ]; then
    printf "%s\n" "$root"
    exit 0
  fi
done
echo "Could not find a muOS PortMaster root under /mnt/mmc or /mnt/sdcard." >&2
exit 1
')"

tools/package-portmaster.sh out >/dev/null
package_root="out/slaytheprincess"
launcher="$package_root/Slay the Princess.sh"
payload="$package_root/slaytheprincess"
gamedir="$remote_root/ports/slaytheprincess"
portdir="$remote_root/ROMS/Ports"

printf 'Deploying to %s:%s\n' "$host" "$gamedir"
ssh "$host" mkdir -p "'$gamedir'" "'$portdir'"

# User data and generated files stay put; --delete only prunes the port's own files.
rsync -rt --no-owner --no-group --omit-dir-times "$payload/game/" "$host:$gamedir/game/"
rsync -rt --delete --no-owner --no-group --omit-dir-times \
  --exclude gamefiles/ \
  --exclude game/ \
  --exclude conf/ \
  --exclude renpy/ \
  --exclude log.txt \
  --exclude setup.log \
  "$payload/" "$host:$gamedir/"
rsync -rt --no-owner --no-group --omit-dir-times \
  "$package_root/README.md" "$package_root/gameinfo.xml" "$package_root/port.json" \
  "$host:$gamedir/"
scp "$launcher" "$host:$portdir/Slay the Princess.sh"
ssh "$host" chmod 755 "'$portdir/Slay the Princess.sh'" "'$gamedir/slay-prepare'" "'$gamedir/converter/rastc-encode'" "'$gamedir/converter/ffmpeg'"

if ! ssh "$host" "test -f '$gamedir/game/.converted' || ls '$gamedir'/gamefiles/game/*.rpa >/dev/null 2>&1"; then
  echo "Note: copy the game folder of the Steam install to $gamedir/gamefiles before launching." >&2
fi
