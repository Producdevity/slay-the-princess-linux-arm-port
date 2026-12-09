# Slay the Princess Linux ARM

A [PortMaster](https://portmaster.games) port of Slay the Princess - The Pristine Cut
(Steam app 1989270) for Linux AArch64 handhelds. The game is a Ren'Py 8.0.3 visual novel and
runs on PortMaster's `renpy_8.1.3` runtime.

You need your own copy of the game from Steam. No game data is in this repository. This project
is not affiliated with Black Tabby Games.

Install steps and controls are in the [package README](packaging/ports/slaytheprincess/README.md).

## How it works

The original needs more memory than a 1 GB handheld has. The first launch converts it once:

- Images become ASTC textures at half size, which the GPU reads without unpacking them.
  This comes from [renpy-astc](https://github.com/Producdevity/renpy-astc), which works with any
  Ren'Py game.
- Videos are re-encoded at half size, because small processors cannot decode them in time.

Two scripts in `game/` adapt the game itself:

- `00port_shader.rpy` replaces the shader behind the hand-drawn wobble with a cheaper one.
- `00port_language.rpy` loads only the selected language. Changing it restarts the game.

## Layout

- `packaging/ports/slaytheprincess`: the PortMaster port folder.
  - `Slay the Princess.sh`: launcher.
  - `slaytheprincess/slay-prepare`: first-launch conversion, run by PortMaster's patcher.
  - `slaytheprincess/profile.json`: conversion settings.
  - `slaytheprincess/game`: the scripts above.
- `tools/package-portmaster.sh`: builds the port folder and zip.
- `scripts/deploy-muos.sh`: copies the port to a muOS device.

## Package

Build [renpy-astc](https://github.com/Producdevity/renpy-astc) first, then:

```sh
RENPY_ASTC_DIR=/path/to/renpy-astc tools/package-portmaster.sh out
```

This writes `out/slaytheprincess/` and `out/slaytheprincess.zip`.

## Deploy

```sh
scripts/deploy-muos.sh [ssh-host]
```

The host defaults to `SLAY_DEPLOY_HOST`, then `muos_35-h`. `gamefiles/`, `conf/` and the
converted game stay on the device.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT, see [LICENSE](LICENSE) and [third-party notices](THIRD_PARTY_NOTICES.md).
