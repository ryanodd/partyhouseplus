if (subState == 0)
{
    if (stateTimer++ >= 32)
    {
        subState++;
        stateTimer = 0;
    }
}
else if (subState == 1)
{
    scrBGM(bgm05_intro);
    obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        style = 2;
        scrollX = 216;
        scrollLines = 30;
        scrollMax = scrollLines;
        scrollSpeed = 0.18;
        
        for (var n = 0; n < scrollLines; n++)
            strScroll[n] = scrStringManual("game_credits_5_" + string(n + 1), 0);
    }
    
    instance_create(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)) + 88, o05_EndChar);
    subState += 1;
}
else if (subState == 2)
{
    if (!instance_exists(oDCut))
    {
        subState += 1;
        stateTimer = 60;
    }
}
else if (subState == 3)
{
    if (stateTimer > 0)
        stateTimer -= 1;
    else if (fire2pressed)
        scrExitToTitleScreen();
}
