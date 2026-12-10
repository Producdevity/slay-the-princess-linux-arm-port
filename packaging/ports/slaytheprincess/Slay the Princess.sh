#!/bin/bash

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

export GAMEDIR="/$directory/ports/slaytheprincess"
cd "$GAMEDIR"
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1
# Testers send log.txt; this names the package and device even when the game never starts.
echo "Package $(cat VERSION), $DEVICE_NAME ($DEVICE_CPU, ${DEVICE_RAM} GB), $CFW_NAME $CFW_VERSION, kernel $(uname -r)"

runtime="renpy_8.1.3"
if [ ! -f "$controlfolder/libs/${runtime}.squashfs" ]; then
  if [ ! -f "$controlfolder/harbourmaster" ]; then
    pm_message "This port requires the latest PortMaster to run, please go to https://portmaster.games/ for more info."
    sleep 5
    exit 1
  fi
  $ESUDO $controlfolder/harbourmaster --quiet --no-check runtime_check "${runtime}.squashfs"
fi

# The first launch converts gamefiles/ into game/.
if [ ! -f "$GAMEDIR/game/.converted" ]; then
  export PATCHER_FILE="$GAMEDIR/slay-prepare"
  export PATCHER_GAME="Slay the Princess"
  export PATCHER_TIME="about an hour"
  $ESUDO chmod +x "$PATCHER_FILE" "$GAMEDIR/converter/rastc-encode" "$GAMEDIR/converter/ffmpeg"
  source "$controlfolder/utils/patcher.txt"
  if [ ! -f "$GAMEDIR/game/.converted" ]; then
    pm_message "The game setup did not finish. See slaytheprincess/setup.log."
    sleep 5
    pm_finish
    exit 1
  fi
fi

mkdir -p "$GAMEDIR/conf"
bind_directories ~/.renpy/ "$GAMEDIR/conf/"

renpydir="$GAMEDIR/renpy"
$ESUDO mkdir -p "$renpydir"
$ESUDO umount "$renpydir/game" 2>/dev/null || true
$ESUDO umount "$renpydir" 2>/dev/null || true
$ESUDO mount "$controlfolder/libs/${runtime}.squashfs" "$renpydir"
$ESUDO mount --bind "$GAMEDIR/game" "$renpydir/game"

export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
export PYTHONHOME="$renpydir/"
export PYTHONPATH="$renpydir/lib/python3.9"
export RENPY_RENDERER=gles2
# The game's own controller layout and menus.
export RENPY_VARIANT=console
export RENPY_LOG_TO_STDOUT=1
export STP_LANGUAGE_FILE="$GAMEDIR/conf/language"
export SPO_CONFIG="$GAMEDIR/conf/overlay.ini"
export SPO_PORT_NAME="Slay the Princess"
export SPO_PORT_VERSION="$(cat VERSION)"
export SPO_PORT_AUTHOR="Producdevity"

if [ -f "${controlfolder}/libgl_${CFW_NAME}.txt" ]; then
  source "${controlfolder}/libgl_${CFW_NAME}.txt"
else
  source "${controlfolder}/libgl_default.txt"
fi

pm_platform_helper "$renpydir/startRENPY"
# Ren'Py reads the controller itself; this only provides the exit hotkey.
$GPTOKEYB "startRENPY" &

# Status 85 asks for a restart: the game changed to a language that was not loaded.
status=85
while [ "$status" -eq 85 ]; do
  LD_PRELOAD="$GAMEDIR/libs.aarch64/libspo_preload.so${LD_PRELOAD:+:$LD_PRELOAD}" "$renpydir/startRENPY"
  status=$?
done
echo "Exit status $status"

if [[ "$PM_CAN_MOUNT" != "N" ]]; then
  $ESUDO umount "$renpydir/game"
  $ESUDO umount "$renpydir"
fi
pm_finish
