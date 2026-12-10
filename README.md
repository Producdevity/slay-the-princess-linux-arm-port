# Slay the Princess Linux ARM

A [PortMaster](https://portmaster.games) port of Slay the Princess - The Pristine Cut
(Steam app 1989270) for Linux AArch64 handhelds. The game is a Ren'Py 8.0.3 visual novel and
runs on PortMaster's `renpy_8.1.3` runtime.

<p align="center"><img src="packaging/ports/slaytheprincess/screenshot.jpg" alt="Slay the Princess running on a handheld" width="480"></p>

You need your own copy of the game from Steam. No game data is in this repository. This project
is not affiliated with Black Tabby Games.

Install steps and controls are in the [package README](packaging/ports/slaytheprincess/README.md).

## How it works

The original needs more memory than a 1 GB handheld has. The first launch converts it once, on
the device:

- Images become ASTC textures at half size, which the GPU reads without unpacking them.
- Videos are re-encoded at half size, because small processors cannot decode them in time.

Both come from [renpy-handheld](https://github.com/Producdevity/renpy-handheld), which works with
any Ren'Py game. The scripts in `slaytheprincess/game` adapt this game:

| Script | Purpose |
| --- | --- |
| `00port_controls.rpy` | Lets the game's console mode run on the desktop engine |
| `00port_language.rpy` | Loads only the selected language; changing it restarts the game |
| `00port_saves.rpy` | Shortens the pause at each autosave |
| `00port_shader.rpy` | Replaces the shader behind the hand-drawn wobble with a cheaper one |
| `00port_startup.rpy` | Shortens startup and file access pauses |

[sbc-port-overlay](https://github.com/Producdevity/sbc-port-overlay) adds the settings menu and
performance overlay. The launcher preloads it, because the port does not build the engine.

## Layout

- `packaging/ports/slaytheprincess`: the PortMaster port folder.
  - `Slay the Princess.sh`: launcher.
  - `slaytheprincess/slay-prepare`: first-launch conversion, run by PortMaster's patcher.
  - `slaytheprincess/profile.json`: conversion settings.
- `third_party/renpy-handheld`: the pinned toolkit.
- `third_party/sbc-port-overlay`: the pinned overlay.
- `tools/build-overlay.sh`: builds the overlay for the device.
- `tools/package-portmaster.sh`: checks and builds the zip with PortMaster's release tools.
- `tools/deploy.sh`: queues the zip on a device.

## Package

Docker builds the toolkit and the overlay. `PORTMASTER_NEW` is a checkout of
[PortMaster-New](https://github.com/PortsMaster/PortMaster-New).

```sh
git submodule update --init
(cd third_party/renpy-handheld && \
    tools/build-modules.sh 8.1.3 && tools/build-codec.sh && tools/build-ffmpeg.sh)
tools/build-overlay.sh
PORTMASTER_NEW=/path/to/PortMaster-New tools/package-portmaster.sh out
```

Set `RENPY_HANDHELD_DIR` to package with another checkout of the toolkit.

## Deploy

```sh
PORTMASTER_AUTOINSTALL=/mnt/mmc/MUOS/PortMaster/autoinstall tools/deploy.sh HOST
```

The path is the one for muOS; other firmware keeps the folder elsewhere. Open PortMaster on the
device to install the queued zip. An update keeps the saves and the converted game.

## License

Not open source, see [LICENSE](LICENSE) and [third-party notices](THIRD_PARTY_NOTICES.md).
