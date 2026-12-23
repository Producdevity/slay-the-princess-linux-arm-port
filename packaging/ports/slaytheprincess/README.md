## Notes

Thanks to Black Tabby Games for the game, and to the Ren'Py and astcenc developers.

## Installation

You need your own copy of Slay the Princess - The Pristine Cut from Steam (Windows or Linux).

1. In Steam, right-click the game and choose Manage > Browse local files.
2. Copy the `game` folder into `slaytheprincess/gamefiles` in your ports folder. The file
   `slaytheprincess/gamefiles/game/archive.rpa` must exist. On muOS, the ports folder is `ports` at the
   top of the card.
3. Launch the game. The first launch converts the images and videos. This takes about 25 minutes on H700
   devices and about 50 minutes on the R36S. Keep the device charged. To continue an interrupted
   conversion, launch the game again.
4. After the conversion, you can delete the files in `gamefiles`.

| Card space for | Size |
|--|--|
| Game files | 13 to 14 GB |
| Conversion, in addition to the game files | 2 GB |
| Finished port, after deleting `gamefiles` | about 8 GB |

### FAT32 cards

`archive.rpa` (7.5 GB) is too large for FAT32. Split it on a computer with Python 3:

```
python3 slaytheprincess/converter/rastc-convert.py --repack --output split path/to/game/archive.rpa
```

Copy the `.rpa` files from `split` to `gamefiles/game`, then copy the rest of the `game` folder without
`archive.rpa`.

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

A is the bottom face button on every device. Rollback is not available.

A change of the subtitle language restarts the game, which takes about 30 seconds.

## Saves

Saves and settings are in `slaytheprincess/conf`.

## Reporting a problem

Copy the log before you launch the game again, because each launch overwrites it.

- Conversion failed: `slaytheprincess/setup.log`
- Game crashed: `slaytheprincess/log.txt`

## Compile

You need Docker and a checkout of [PortMaster-New](https://github.com/PortsMaster/PortMaster-New).

```shell
git clone --recursive https://github.com/Producdevity/slay-the-princess-linux-arm-port.git
cd slay-the-princess-linux-arm-port
(cd third_party/renpy-handheld && \
    tools/build-modules.sh 8.1.3 && tools/build-codec.sh && tools/build-ffmpeg.sh)
third_party/sbc-port-overlay/tools/build_preload.sh build-overlay
PORTMASTER_NEW=/path/to/PortMaster-New tools/package-portmaster.sh out
```
