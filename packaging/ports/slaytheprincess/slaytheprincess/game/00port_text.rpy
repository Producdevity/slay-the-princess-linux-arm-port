# Larger dialogue for 640x480 screens, where the game's own size is 11 pixels.

# After gui.rpy at -2, and before the styles in screens.rpy at -1.
init -1 python hide:

    import os

    if int(os.environ.get("DISPLAY_HEIGHT") or 480) <= 480:
        gui.dialogue_text_size = 40
        gui.name_text_size = 54
        # Room for six rows, which the longest lines of all languages need.
        gui.textbox_height = 360
        gui.dialogue_width = 1760
