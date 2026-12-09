## Notes

The game runs on the Ren'Py 8.1.3 runtime that PortMaster provides. No game data is
included. You need your own copy of Slay the Princess - The Pristine Cut (Steam app 1989270).

## Installation

1. Install the port.
2. Copy the contents of the `game` folder from your Windows or Linux Steam install into
   `slaytheprincess/gamefiles/`, so that `slaytheprincess/gamefiles/game/archive.rpa` exists.
   The `slaytheprincess` folder sits in your ports folder, next to the
   `Slay the Princess.sh` launcher. On muOS it is `ports/slaytheprincess` at the top of the
   card, while the launcher is in `ROMS/Ports`.
3. Launch the game from the Ports list. The first launch converts the files on the device,
   which takes 20 to 40 minutes. Keep the device charged.

## Saves

Saves and settings are in `slaytheprincess/conf`. Back them up by copying the folder.

## Troubleshooting

`slaytheprincess/log.txt` describes the last launch. Include it when you report a problem.
If the first launch fails, check that `gamefiles/game/archive.rpa` exists.

## Controls

Ren'Py reads the gamepad directly.

| Button | Action |
|--|--|
| A | Advance, select |
| B | Back, game menu |
| Start | Enter |
| Select | Esc |
| D-pad | Move between choices |

Rollback is disabled by the game itself, so the shoulder buttons do not rewind.
