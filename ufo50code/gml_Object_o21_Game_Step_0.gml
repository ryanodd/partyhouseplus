scrGetInput(0);
timer++;

if ((timer % 8) == 0)
    flicker8 = !flicker8;

if ((timer % 16) == 0)
    flicker16 = !flicker16;

if (bgTileSet != bgTileSetOld && bgTransitionTimer == 0)
    bgTransitionTimer = 1;

if (bgTransitionTimer)
{
    bgTransitionTimer--;
    
    if (bgTransitionTimer == 0)
        bgTileSetOld = bgTileSet;
    
    var bg;
    
    if ((floor(bgTransitionTimer / 16) % 2) == 0)
        bg = bgTileSet;
    else
        bg = bgTileSetOld;
    
    for (var i = 0; i < room_width; i += 64)
    {
        var tt = tile_layer_find(5000, i, 0);
        
        if (tile_exists(tt))
            tile_set_region(tt, 64 * bg, 0, 64, 608);
    }
    
    with (o21_BGCloud)
    {
        var cloudType = image_index % 3;
        image_index = cloudType + (bg * 3);
    }
    
    with (o21_SleepPlatform)
        image_index = bg;
}

if (futureState != state)
{
    prevState = state;
    state = futureState;
    subState = 0;
    stateTimer = 0;
}

event_user(state);
