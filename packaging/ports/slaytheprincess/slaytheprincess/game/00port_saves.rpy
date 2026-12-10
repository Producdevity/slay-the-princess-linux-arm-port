# The game autosaves at every menu. Ren'Py keeps a second copy of the saves in the game folder, and
# reads the whole save folder again after each of the nine renames that make room for the new one.

init 1998 python hide:

    def use_one_location():
        locations = renpy.loadsave.location.locations
        if locations[0].active:
            del locations[1:]

    config.start_callbacks.append(use_one_location)

    stock_cycle_saves = renpy.loadsave.cycle_saves

    def cycle_saves(name, count):
        location = renpy.loadsave.location
        scan = location.locations[0].scan
        location.locations[0].scan = lambda: None
        try:
            stock_cycle_saves(name, count)
        finally:
            location.locations[0].scan = scan
        location.scan()

    renpy.loadsave.cycle_saves = cycle_saves
