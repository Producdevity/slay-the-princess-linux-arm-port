#!/bin/sh
# Queues the port for PortMaster's autoinstall on a device reached over SSH.
# Usage: PORTMASTER_AUTOINSTALL=/path/to/PortMaster/autoinstall tools/deploy.sh HOST [ARCHIVE]
set -eu

if [ $# -lt 1 ] || [ $# -gt 2 ]; then
  echo "usage: PORTMASTER_AUTOINSTALL=DIR $0 HOST [ARCHIVE]" >&2
  exit 2
fi
host=$1
archive=${2:-$(dirname "$0")/../out/slaytheprincess.zip}
queue=${PORTMASTER_AUTOINSTALL:?Set PORTMASTER_AUTOINSTALL to the autoinstall folder on the device}

case $host in -* | *[!a-zA-Z0-9_.@:-]*)
  echo "Invalid SSH host: $host" >&2
  exit 2
  ;;
esac
case $queue in
*[!a-zA-Z0-9_./-]*)
  echo "Unsupported characters in $queue" >&2
  exit 2
  ;;
/*/autoinstall) ;;
*)
  echo "Not an absolute autoinstall folder: $queue" >&2
  exit 2
  ;;
esac
[ -f "$archive" ] || {
  echo "Missing $archive. Run tools/package-portmaster.sh first." >&2
  exit 1
}

scp -q -- "$archive" "$host:$queue/.slaytheprincess.zip.part"
# shellcheck disable=SC2029 # $queue is a local variable.
ssh "$host" "chmod 644 '$queue/.slaytheprincess.zip.part' && mv -f '$queue/.slaytheprincess.zip.part' '$queue/slaytheprincess.zip'"
echo "Queued $host:$queue/slaytheprincess.zip. Open PortMaster on the device to install it."
