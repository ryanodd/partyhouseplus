if (subState == 0)
{
    subState = 1;
    weaponAngle = 0;
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        style = 3;
        fontType = -1;
        fontCustom = global.fontGradient;
        fontHeight = 16;
        textAdvance = 5;
        scrollLines = 50;
        scrollMax = 50;
        textLingerTimer = 240;
        
        for (var n = 0; n < scrollLines; n++)
        {
            strScroll[n] = scrStringManual("game_credits_42_" + string(n + 1), 0);
            strScroll[n] = string_even(strScroll[n], 3);
        }
    }
}
else if (subState == 1)
{
    stateTimer++;
    
    if ((stateTimer % 8) == 0)
        weaponAngle += 90;
    
    if (!ver(oDCut))
    {
        subState = 2;
        stateTimer = 0;
    }
}
else if (subState == 2)
{
    if ((stateTimer % 8) == 0)
        weaponAngle += 90;
    
    if (stateTimer >= 120 && fire2pressed)
        scrExitToTitleScreen();
    else
        stateTimer++;
}
