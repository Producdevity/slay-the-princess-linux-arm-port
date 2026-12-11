# Third-party notices

## Ren'Py

The port runs the game on the Ren'Py 8.1.3 runtime that PortMaster provides
(`renpy_8.1.3.squashfs`). Ren'Py is licensed under the MIT License, with some
components under other free licenses; see <https://www.renpy.org/doc/html/license.html>.
This repository does not contain Ren'Py.

## renpy-handheld

The package contains [renpy-handheld](https://github.com/Producdevity/renpy-handheld) (MIT) with its
converter, which includes astc-encoder (Apache 2.0), stb_image (MIT), libwebp (BSD), and FFmpeg
(LGPL 2.1 or later) with libvpx (BSD). The licences are in `licenses/`. FFmpeg is a separate
program, `converter/ffmpeg`, and can be replaced. renpy-handheld's `tools/build-ffmpeg.sh` builds it
from the source versions in `versions/ffmpeg.env`.

## sbc-port-overlay

The package contains [sbc-port-overlay](https://github.com/Producdevity/sbc-port-overlay) (MIT) as
`libs.aarch64/libspo_preload.so`. Its Spleen font is BSD-2-Clause.

## PortMaster

The launcher uses PortMaster's `control.txt`, `harbourmaster`, `utils/patcher.txt`
and GPTK helpers at run time. PortMaster is not included; see
<https://portmaster.games>.

## Game data

Slay the Princess - The Pristine Cut is the work of Black Tabby Games. No game
files are distributed by this project. The choice screen in `00port_text.rpy` is
adapted from the game's own, and the cover and screenshot show the game. Players
supply the files from their own copy of the game. This project is not affiliated
with Black Tabby Games or Valve.
