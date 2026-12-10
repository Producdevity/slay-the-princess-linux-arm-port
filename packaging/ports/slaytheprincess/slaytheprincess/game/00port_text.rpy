# Larger text for 640x480 screens, where the game's menus are 8 to 12 pixels high.

# After gui.rpy at -2, and before the styles in screens.rpy at -1.
init -1 python hide:

    import os

    if int(os.environ.get("DISPLAY_HEIGHT") or 480) <= 480:
        config.variants.insert(0, "port_small")

        gui.dialogue_text_size = 40
        gui.name_text_size = 54
        gui.dialogue_width = 1760
        # Six rows, which the longest lines of all languages need. The box keeps its height, because
        # the Princess's lines are placed from its top.
        gui.name_ypos -= 81
        gui.dialogue_ypos -= 81

        gui.interface_text_size = 45
        gui.button_text_size = 45
        gui.label_text_size = 45
        gui.notify_text_size = 39
        gui.page_button_text_size = 48
        gui.slot_button_text_size = 32
        gui.slot_spacing = 45

        gui.choice_button_text_size = 45
        gui.choice_button_width = 520
        gui.choice_spacing = 16

        # Entries as high as their text.
        gui.history_height = None
        gui.history_name_width = 290
        gui.history_name_xpos = 290
        gui.history_text_xpos = 310
        gui.history_text_width = 1055

        gui.pref_spacing = 12
        gui.radio_button_borders = Borders(27, 0, 6, 0)
        gui.check_button_borders = Borders(27, 0, 6, 0)

# After screens.rpy.

# The game lowers the interface size for Polish and Korean.
style gui_text:
    variant "port_small"
    size 45

style slot_grid:
    variant "port_small"
    xspacing 15

style pref_label_text:
    variant "port_small"
    size 38

style pref_vbox:
    variant "port_small"
    xsize 360

style game_menu_content_frame:
    variant "port_small"
    right_margin 0

# The options in the preferences.
style kelmscott:
    variant "port_small"
    size 42

style history_window:
    variant "port_small"
    bottom_margin 18

# Menu entries too long for the column at full size.
translate german style main_menu_button_text:
    variant "port_small"
    size 37

translate german style navigation_button_text:
    variant "port_small"
    size 40

translate spanish_latam style main_menu_button_text:
    variant "port_small"
    size 37

translate spanish_latam style navigation_button_text:
    variant "port_small"
    size 40

translate french style main_menu_button_text:
    variant "port_small"
    size 40

translate spanish_eu style main_menu_button_text:
    variant "port_small"
    size 42

# The game's panel is 500 wide; its backdrop has room for more.
screen choice(items):
    variant "port_small"
    style_prefix "choice"

    default yadj = ui.adjustment()

    for name in ("K_UP", "pad_dpup_press", "pad_lefty_neg", "pad_righty_neg"):
        key name action ScrollViewport(yadj, "up")
        key "repeat_" + name action ScrollViewport(yadj, "up")
    for name in ("K_DOWN", "pad_dpdown_press", "pad_lefty_pos", "pad_righty_pos"):
        key name action ScrollViewport(yadj, "down")
        key "repeat_" + name action ScrollViewport(yadj, "down")

    add "gui/choices_backdrop.png"

    viewport:
        yadjustment yadj
        mousewheel True
        scrollbars "vertical"
        pos (1290, 25)
        xysize (620, 650)

        vbox:
            for index, item in enumerate(items):
                hbox:
                    spacing 5
                    if hovered_choice == index:
                        $ update_choice_icon()
                        add choice_icon yalign 0.5 xysize (48, 48)
                    else:
                        null width 48
                    textbutton item.caption:
                        action [item.action, Function(narrator.add_history, kind="adv", who="", what=__(item.caption))]
                        hovered SetVariable("hovered_choice", index)
                        unhovered SetVariable("hovered_choice", -1)
                        keyboard_focus True
                        default_focus index == 0
