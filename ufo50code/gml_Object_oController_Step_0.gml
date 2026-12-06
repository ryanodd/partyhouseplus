if (delta_time < 2000000)
    totalTime += delta_time;

steam_update();

if (!global.steamReady)
{
    if (steam_initialised())
    {
        if (steam_stats_ready())
            global.steamReady = true;
    }
}

if (steam_is_overlay_activated())
    global.steamOverlayActivated = true;
else
    global.steamOverlayActivated = false;
