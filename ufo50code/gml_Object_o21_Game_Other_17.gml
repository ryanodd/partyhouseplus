if (subState == 0)
{
    scrBGM(bgm21_stingWin, false);
    subState++;
    
    with (o21_Camera)
        x = 384;
    
    scrTransition(4, 32, 0, -1, true);
    
    with (oJPlat____Floor)
        instance_destroy();
    
    with (o21_Waldorf)
        instance_destroy();
    
    with (o21_Fish)
        instance_destroy();
    
    with (o21_Weathervane)
        instance_destroy();
    
    with (o21_FishAppear)
        instance_destroy();
    
    rainbow[0] = 9;
    rainbow[1] = 2;
    rainbow[2] = 3;
    rainbow[3] = 12;
    rainbow[4] = 13;
    rainbow[5] = 14;
    rainbow[6] = 15;
    rainbowIndex = 0;
}

if (subState == 1)
{
    stateTimer++;
    
    if ((stateTimer % 8) == 0)
        rainbowIndex++;
    
    if (rainbowIndex > 6)
        rainbowIndex = 0;
    
    with (o21_Camera)
        x += 4;
    
    if (fire2pressed && scrTransitionDone())
    {
        scrSfx(soundTransition, 5);
        muteBGM();
        subState++;
        scrTransition(3, 32, 0, -1, false);
    }
    
    if (camera_get_view_x(view_get_camera(0)) >= (room_width - 384))
    {
        subState++;
        scrTransition(2, 32, 0, -1, false);
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
        futureState = STATE_WAR_SETUP;
}
