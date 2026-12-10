# Keeps the garbage collector away from the loaded script. It has over a million objects that are
# never freed, and every full collection spends two seconds on them.

python early hide:

    import gc
    gc.disable()

init 1998 python hide:

    import gc
    gc.freeze()
    gc.enable()

    # Every file access hands the interpreter lock to the background threads, and getting it back
    # takes up to this long. The default of 5 ms drops frames during autosaves and image loading.
    import sys
    sys.setswitchinterval(0.0005)
