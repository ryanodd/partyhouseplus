if (!window_has_focus())
{
    if (global.windowHasFocus)
        global.windowHasFocus = false;
}
else if (!global.windowHasFocus)
{
    if (global.fullscreen)
    {
        window_set_fullscreen(false);
        window_set_fullscreen(true);
    }
    
    global.windowHasFocus = true;
}
