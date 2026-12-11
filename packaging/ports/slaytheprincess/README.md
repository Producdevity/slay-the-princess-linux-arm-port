## Notes

The game runs on the Ren'Py 8.1.3 runtime that PortMaster provides, with its own controller
layout and menus.

Thanks to Black Tabby Games for the game, and to the Ren'Py and astcenc developers.

## Installation

Game files are not included. You need your own copy of Slay the Princess - The Pristine Cut
from Steam (Windows or Linux).

1. Copy the `game` folder of your Steam install into `slaytheprincess/gamefiles`, so that
   `slaytheprincess/gamefiles/game/archive.rpa` exists. To find it in Steam, right-click the
   game and choose Manage > Browse local files. `slaytheprincess` is in your ports folder; on
   muOS that is `ports/slaytheprincess` at the top of the card.
2. The `game` folder takes 13 to 14 GB on the card. Keep another 2 GB free for the setup.
3. Launch the game. The first launch converts the images and videos on the device, which takes
   about 25 minutes on an H700 device and about 50 on an R36S. Keep the device charged. If you
   stop it, the next launch continues.
4. When the setup is done you can delete the files in `gamefiles`. The port then takes about 8 GB.

### FAT32 cards

FAT32 cannot hold `archive.rpa` (7.5 GB). Split it on a computer with Python 3, using the
converter in the port folder:

```
python3 slaytheprincess/converter/rastc-convert.py --repack --output split path/to/game/archive.rpa
```

Copy the `.rpa` files from `split` to `gamefiles/game` instead of `archive.rpa`, together with
the rest of the `game` folder.

## Controls

| Button | Action |
|--|--|
| A | Advance, select |
| B | Close the help, language and gallery screens |
| X | Auto-advance |
| Y | Hide the interface |
| L1 | Quick save |
| R1 | Skip |
| Select | Quick load |
| Start | Open or close the menu |
| D-pad, left stick | Choose |
| Menu | Settings and performance overlay |
| Select + Start | Quit |

A is the south button, whatever its label says. The game has no rollback.

Changing the subtitle language restarts the game, which takes about half a minute.

## Saves

Saves and settings are in `slaytheprincess/conf`.

## Problems

Include `slaytheprincess/setup.log` if the setup fails, and `slaytheprincess/log.txt` if the
game does. Launching again overwrites them.

## Compile

Needs Docker and a checkout of [PortMaster-New](https://github.com/PortsMaster/PortMaster-New).

```shell
git clone --recursive https://github.com/Producdevity/slay-the-princess-linux-arm-port.git
cd slay-the-princess-linux-arm-port
(cd third_party/renpy-handheld && \
    tools/build-modules.sh 8.1.3 && tools/build-codec.sh && tools/build-ffmpeg.sh)
third_party/sbc-port-overlay/tools/build_preload.sh build-overlay
PORTMASTER_NEW=/path/to/PortMaster-New tools/package-portmaster.sh out
```
