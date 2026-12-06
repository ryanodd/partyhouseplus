if (subState == 0)
{
    subState++;
    
    if (timer <= CHERRY_GOAL)
        scrWin(2);
    else
        scrWin(1);
    
    scrSaveGame(0);
    
    with (o48_Spaceman)
        instance_destroy();
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        muteBGM();
        scrSfx(soundUFOLand, 79);
        stateTimer = 0;
        
        with (o48_UFO)
        {
            timer = 0;
            accel = 0;
            image_index = 1;
            shadowOn = true;
        }
        
        subState = 2;
    }
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        scrSfx(soundUFOTakeoff, 80);
        stateTimer = 0;
        subState = 3;
    }
}

if (subState == 3)
{
    with (o48_UFO)
    {
        accel += 0.043;
        y -= accel;
        timer++;
        
        if (timer >= 10)
        {
            timer = 0;
            instance_create(x + 16 + scrIRandomRange(-8, 8), y + 32 + scrIRandomRange(-8, 8), o48_Explosion);
        }
        
        if (y < (camera_get_view_y(view_get_camera(0)) - 100))
            instance_destroy();
    }
    
    if (!verify(o48_UFO))
        subState++;
}

if (subState == 4)
{
    stateTimer++;
    
    if (stateTimer >= 48)
        subState = 5;
}

if (subState == 5)
{
    subState = 6;
    var windowCenter = scrQuantize(((camera_get_view_x(view_get_camera(0)) + BORDER_LEFT + camera_get_view_x(view_get_camera(0)) + 384) - BORDER_RIGHT) / 2, 8);
    var screenCenter = scrQuantize((camera_get_view_x(view_get_camera(0)) + camera_get_view_x(view_get_camera(0)) + 384) / 2, 8);
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        xShift = windowCenter - screenCenter;
        style = 3;
        fontType = -1;
        fontCustom = global.fontBlocky;
        fontHeight = 8;
        textAdvance = 3;
        scrollLines = 24;
        
        for (var n = 0; n < scrollLines; n++)
        {
            strScroll[n] = scrStringManual("game_credits_48_" + string(n + 1), 0);
            strScroll[n] = string_even(strScroll[n], 3);
        }
    }
}

if (subState == 6)
{
    if (!verify(oDCut))
        scrExitToTitleScreen();
}
