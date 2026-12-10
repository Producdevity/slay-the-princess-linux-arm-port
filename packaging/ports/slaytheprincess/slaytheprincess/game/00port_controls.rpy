# In console mode the game compares events with this constant, which desktop builds of the engine
# do not have. No event has a negative type.

python early hide:

    import pygame_sdl2

    pygame_sdl2.CONTROLLERSENSORUPDATE = -1
