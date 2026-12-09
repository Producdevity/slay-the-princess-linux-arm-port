# Loads the scripts of the selected language only. All twelve translations
# together need about 800 MB of RAM.
#
# STP_LANGUAGE_FILE    Keeps the selected language between launches.
#
# Selecting a language that is not loaded ends the game with status 85, which
# tells the launcher to start it again. The game continues where it was.

python early hide:

    import os
    import renpy

    path = os.environ.get("STP_LANGUAGE_FILE")

    if path:

        try:
            with open(path) as f:
                selected, _, resume = f.read().strip().partition(" ")
        except IOError:
            selected = resume = ""

        def write(*words):
            with open(path, "w") as f:
                f.write(" ".join(words))

        if resume:
            write(selected)
            renpy.session["_reload_slot"] = "_reload-1"

        files = renpy.game.script.script_files
        skipped = set()

        # The engine is iterating over this list, so it has to change in place.
        for i in range(len(files) - 1, -1, -1):
            parts = files[i][0].split("/")

            if parts[0] == "tl" and len(parts) > 2 and parts[1] not in (selected, "None"):
                skipped.add(parts[1])
                del files[i]

        def restart_for_language():
            language = renpy.game.preferences.language

            if language not in skipped:
                return

            store = renpy.store

            # The splash screen runs without a game menu.
            if store.main_menu or store._in_replay or not store._game_menu_screen:
                write(language)
            else:
                renpy.exports.save("_reload-1", "language change")
                write(language, "resume")

            renpy.exports.quit(status=85)

        renpy.config.start_interact_callbacks.append(restart_for_language)
