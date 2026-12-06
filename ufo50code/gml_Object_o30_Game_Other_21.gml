if (subState == 0)
{
    scrBGM(bgm00_alpha_intro);
    subState = 1;
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        fontType = 1;
        fontHeight = 16;
        style = 2;
        scrollX = 192;
        scrollCentered = true;
        strScroll = scrStringSplit("intro", 37, 0);
        scrollLines = array_length(strScroll);
        scrollMax = scrollLines;
        
        for (var i = 0; i < scrollLines; i++)
            strScroll[i] = string_even(strScroll[i], 1);
    }
}
else if (subState == 1)
{
    if (fire2pressed)
    {
        with (oDCut)
            instance_destroy();
    }
    
    if (!verify(oDCut))
    {
        muteBGM();
        scrBGM(bgm00_alpha_stingStart, false);
        instance_create(x, y, oTextBlink);
        
        with (oTextBlink)
        {
            str = scrStringExt("opening_text", "*", 36, 4);
            yPos = 96;
        }
        
        subState = 2;
    }
}
else if (subState == 2)
{
    if (!verify(oTextBlink))
    {
        stateTimer++;
        
        if (stateTimer >= 16)
        {
            futureState = STATE_SETUP;
            scrResetSpeedRun();
            kills = 0;
            upgrades = 0;
        }
    }
}
