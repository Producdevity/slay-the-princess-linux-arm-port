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

source "$GAMEDIR/portmaster/renpy-functions"

# The first launch converts gamefiles/ into game/.
if [ ! -f "$GAMEDIR/game/.converted" ]; then
  export PATCHER_FILE="$GAMEDIR/portmaster/setup"
  export PATCHER_GAME="Slay the Princess"
  export PATCHER_TIME="about 40 minutes"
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

renpy_mount renpy_8.1.3

export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
export RENPY_RENDERER=gles2
# The game's own controller layout and menus.
export RENPY_VARIANT=console
export RENPY_LOG_TO_STDOUT=1
export RENPY_HANDHELD_LANGUAGE="$GAMEDIR/conf/language"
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
$GPTOKEYB2 "startRENPY" &

LD_PRELOAD="$GAMEDIR/libs.aarch64/libspo_preload.so${LD_PRELOAD:+:$LD_PRELOAD}" renpy_run
echo "Exit status $?"

if [[ "$PM_CAN_MOUNT" != "N" ]]; then
  renpy_unmount
fi
pm_finish
