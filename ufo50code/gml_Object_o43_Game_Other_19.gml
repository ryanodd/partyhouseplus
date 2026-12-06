if (subState == 0)
{
    subState = 1;
    scrBGM(bgm43_ending);
    winners[athlete[1]] = true;
    winners[athlete[2]] = true;
    
    if (blowouts >= CHERRY_GOAL)
        scrWin(2);
    else
        scrWin(1);
    
    scrSaveGame(0);
    scrTransition(15, 32, 0, -1, false);
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        subState = 2;
        var winAvatar = instance_create(128, 112, o43_Draftable);
        
        if (verify(winAvatar))
        {
            winAvatar.sprite_index = chars[athlete[1]][SPRITE];
            winAvatar.image_speed = 0;
            winAvatar.image_index = 0;
            winAvatar.charID = athlete[1];
        }
        
        winAvatar = instance_create(252, 112, o43_Draftable);
        
        if (verify(winAvatar))
        {
            winAvatar.sprite_index = chars[athlete[2]][SPRITE];
            winAvatar.image_speed = 0;
            winAvatar.image_index = 0;
            winAvatar.charID = athlete[2];
            winAvatar.image_xscale = -1;
        }
        
        bgColor = 0;
        transColor = 0;
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
    {
        with (oTransition)
            instance_destroy();
        
        bgColor = transColor;
        
        do
            transColor = global.palette[scrChoose(17, 18, 19, 20, 21, 22, 23)];
        until (transColor != bgColor);
        
        scrTransition(-1, 120, bgColor, 2, false);
        scrTransition(3, 120, transColor, 1, false);
    }
    
    if (fire2pressed)
        subState = 3;
}

if (subState == 3)
{
    with (oTransition)
        instance_destroy();
    
    with (o43_Draftable)
        instance_destroy();
    
    subState = 4;
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        style = 2;
        scrollX = 192;
        scrollLines = 30;
        scrollCentered = true;
        scrollSpeed = 0.2;
        
        for (var n = 0; n < scrollLines; n++)
        {
            strScroll[n] = scrStringManual("game_credits_43_" + string(n + 1), 0);
            strScroll[n] = string_even(strScroll[n], 3);
        }
    }
}

if (subState == 4)
{
    if (!ver(oDCut))
    {
        muteBGM();
        scrExitToTitleScreen();
    }
}
