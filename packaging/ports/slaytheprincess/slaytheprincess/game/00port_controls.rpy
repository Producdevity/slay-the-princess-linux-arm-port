# The launcher selects the game's console mode, which reads this event from controllers with a
# gyroscope. The developers' own engine build defines it, the standard one does not.

python early hide:

    import pygame_sdl2

    if not hasattr(pygame_sdl2, "CONTROLLERSENSORUPDATE"):
        pygame_sdl2.CONTROLLERSENSORUPDATE = -1
