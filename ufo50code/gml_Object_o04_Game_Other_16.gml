if (substate == 0)
{
    scrBGM(bgm04_end, false);
    substate = 1;
    scr04_ClearLevel();
    instance_create(96, 16, o04_EndingScene);
}

if (substate == 1)
{
    stateTimer++;
    
    if ((stateTimer % 12) == 0)
    {
        with (o04_EndingScene)
        {
            image_index++;
            
            if (image_index == 18)
            {
                other.substate = 2;
                other.stateTimer = 0;
            }
        }
    }
}

if (substate == 2)
{
    stateTimer++;
    
    if (stateTimer >= 120)
    {
        with (o04_EndingScene)
        {
            image_index++;
            other.substate = 3;
            other.stateTimer = 0;
        }
    }
}

if (substate == 3)
{
    stateTimer++;
    
    if (stateTimer >= 160)
    {
        scrMessageSet(scrStringExt("the_end", 0, 0, 4));
        substate = 4;
        stateTimer = 0;
    }
}

if (substate == 4)
{
    if (fire2pressed && textMessagePos >= textMessageLength)
    {
        substate = 5;
        stateTimer = 0;
        
        with (o04_EndingScene)
            image_index++;
    }
}

if (substate == 5)
{
    stateTimer++;
    
    if (stateTimer >= 16)
    {
        with (o04_EndingScene)
            instance_destroy();
        
        substate = 6;
    }
}

if (substate == 6)
{
    substate = 7;
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        style = 2;
        scrollX = 192;
        scrollLines = 33;
        scrollMax = 33;
        scrollCentered = true;
        
        for (var n = 0; n < scrollLines; n++)
        {
            strScroll[n] = scrStringManual("game_credits_4_" + string(n + 1), 0);
            strScroll[n] = string_even(strScroll[n], 3);
        }
    }
}

if (substate == 7)
{
    if (!ver(oDCut))
        scrExitToTitleScreen();
}
