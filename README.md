# Slay the Princess for Linux ARM handhelds

A [PortMaster](https://portmaster.games) port of Slay the Princess - The Pristine Cut
([Steam](https://store.steampowered.com/app/1989270)) for AArch64 handhelds, including devices with 1 GB of RAM.

<p align="center"><img src="packaging/ports/slaytheprincess/screenshot.jpg" alt="Slay the Princess running on a handheld" width="480"></p>

You need your own copy of the game. The port contains no game files.

See the [package README](packaging/ports/slaytheprincess/README.md) for installation, controls and build
steps.

## How it works

The original game runs out of memory on a handheld with 1 GB of RAM. On first launch, the port converts
the images and videos of the game to smaller versions. This happens once, on the device.

| Component | Purpose |
|--|--|
| PortMaster's `renpy_8.1.3` runtime | Runs the game, which was made with Ren'Py 8.0.3 |
| [renpy-handheld](https://github.com/Producdevity/renpy-handheld) | Converts the images and videos, loads only the selected language, shortens loading and autosaves |
| [sbc-port-overlay](https://github.com/Producdevity/sbc-port-overlay) | Settings menu and performance overlay |
| `00port_display.rpy` | Turns off the depth buffers, which the game does not use |
| `00port_shader.rpy` | Replaces the shader of the hand-drawn wobble effect with a faster one |
| `00port_text.rpy` | Enlarges the text on 640x480 screens |

## Layout

| Path | Contents |
|--|--|
| `packaging/ports/slaytheprincess/` | The PortMaster port: launcher, scripts and conversion settings |
| `third_party/` | renpy-handheld and sbc-port-overlay |
| `tools/package-portmaster.sh` | Builds and checks the zip |
| `tools/deploy.sh` | Copies the zip to a device over SSH |

## Deploying to a device

```sh
PORTMASTER_AUTOINSTALL=/mnt/mmc/MUOS/PortMaster/autoinstall tools/deploy.sh HOST
```

This path is for muOS. Open PortMaster on the device to install the zip. Updates keep the saves and the
converted game.

## Contributing

Install [pre-commit](https://pre-commit.com) and run `pre-commit install` once. It formats and lints each commit;
`pre-commit run --all-files` checks the whole repository.

## License

The port is licensed under the [MIT License](LICENSE). The game and the bundled components have their own
licenses, see [third-party notices](THIRD_PARTY_NOTICES.md).

This project is not affiliated with Black Tabby Games.
