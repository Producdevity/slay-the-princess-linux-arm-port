# Contributing

Contributions are welcome: bug reports, fixes, device support and performance work.

## Understand what you submit

Be ready to explain every line you add or remove, and why, in your own words. AI assistants
are fine to use: review what they write as you would anyone else's code, and say in the pull
request that you used one. If you can't explain a change yet, open an issue or a draft pull
request and ask; that is a good way to start.

## What belongs here

This repository holds the Slay the Princess port: its launcher, first-launch conversion,
packaging and deployment. Changes to texture or video conversion belong in
[renpy-astc](https://github.com/Producdevity/renpy-astc), which knows nothing about this game.

## Pull requests

- Keep each pull request to one change a reviewer can read line by line. Keep related changes
  together and unrelated ones apart.
- Fix a reported problem or a clear gap. For larger features, open an issue first to agree on
  the approach before building it.
- Follow the surrounding code.
- Say in your own words what the change does and how you tested it.

## Testing

- Run `bash -n` and `shellcheck` on the scripts you change.
- Test on a handheld through its frontend and the PortMaster launcher, and name the device
  and firmware.

## Game data

Keep game files out of the repository: `.rpa` archives, scripts, art, audio, converted
output and saves. Players supply their own copy.

## License

Contributions are licensed under the MIT License, like the port's own code.
