if (subState == 0)
{
    if (stateTimer++ >= 60)
    {
        stateTimer = 0;
        subState++;
        scrTransition(-1, 32, 0, -1, false);
        wakeY = 0;
        changedRooms = false;
        percent = targetPercent;
        scrSaveGame(0);
    }
}

if (subState == 1)
{
    if (scrTransitionDone() && room != rm21_Waldorf)
    {
        room_goto(rm21_Waldorf);
        changedRooms = true;
    }
    else if (scrTransitionDone() && changedRooms)
    {
        tile_layer_delete(5000);
        
        for (var i = 0; i < room_width; i += 64)
            tile_add(bg21_Waldorf, 0, 0, 64, 608, i, 0, 5000);
        
        changedRooms = false;
    }
    else if (scrTransitionDone())
    {
        subState++;
        scrTransition(7, 16, 0, -1, true);
        set_view(0, 392);
        __view_set(e__VW.HBorder, 0, 170);
        __view_set(e__VW.VBorder, 0, 100);
        __view_set(e__VW.Object, 0, o21_Camera);
        
        with (o21_Camera)
        {
            x = 0;
            y = room_height;
        }
        
        scr21_ClearObjects();
        bgTileSet = 1;
        
        for (var i = 0; i < 384; i += 64)
            instance_create(i, 576, o21_SleepPlatform);
        
        mainWalrus = -4;
        
        for (var i = 0; i < 384; i += 32)
        {
            var wal = instance_create(i, 560, o21_SleepingWalrus);
            
            with (wal)
            {
                faceDirection = scrChoose(1, -1);
                x = scrChoose(x - 8, x, x + 8);
                depth = scrChoose(105, 104, 103, 102, 101);
                
                if (i == 192)
                {
                    depth = 100;
                    sprite_index = s21_Waldorf;
                    other.mainWalrus = id;
                }
            }
        }
    }
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 96)
    {
        mute(soundDie);
        scrSfx(soundWakeUp, 10);
        subState++;
        stateTimer = 0;
        
        with (mainWalrus)
        {
            state = STATE_AWAKENED;
            timer = 0;
        }
    }
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        subState++;
        stateTimer = 0;
    }
}

if (subState == 4)
{
    if (pressUp || pressDown)
    {
        scrSfx(soundShopNavi, 20);
        wakeY = !wakeY;
    }
    
    if (fire2pressed)
    {
        if (wakeY == 0)
        {
            scrSfx(soundTransition, 30);
            scrTransition(7, 64, 0, -1, false);
            subState = 5;
            
            with (mainWalrus)
            {
                image_index = FRAME_SLEEP1;
                state = STATE_ASLEEP;
            }
        }
        else
        {
            scrExitToTitleScreen();
            exit;
        }
    }
}

if (subState == 5)
{
    if (scrTransitionDone())
        futureState = STATE_LEVEL_GEN;
}

enum e__VW
{
    XView,
    YView,
    WView,
    HView,
    Angle,
    HBorder,
    VBorder,
    HSpeed,
    VSpeed,
    Object,
    Visible,
    XPort,
    YPort,
    WPort,
    HPort,
    Camera,
    SurfaceID
}
