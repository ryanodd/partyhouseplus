if (subState == 0)
{
    scrBGM(bgm00_alpha_end);
    subState = 1;
    cutImage = 0;
    scrTransition(15, 64, 0, -1, true);
}
else if (subState == 1)
{
    if (scrTransitionDone())
    {
        stateTimer++;
        
        if (stateTimer >= 48)
        {
            subState = 2;
            stateTimer = 0;
            scrMessageSet(scrString("ending_1"));
            scrMessageInsertBreaks(352);
        }
    }
}
else if (subState == 2)
{
    if (textMessagePos >= textMessageLength && fire2pressed)
    {
        scrMessageSet(scrString("ending_2"));
        scrMessageInsertBreaks(352);
        subState = 3;
    }
    else if (fire2pressed)
    {
        textMessagePos = textMessageLength;
    }
}
else if (subState == 3)
{
    if (textMessagePos >= textMessageLength && fire2pressed)
    {
        scrMessageSet("");
        cutImage = 1;
        subState = 4;
    }
    else if (fire2pressed)
    {
        textMessagePos = textMessageLength;
    }
}
else if (subState == 4)
{
    stateTimer++;
    
    if (stateTimer >= 64)
    {
        stateTimer = 0;
        cutImage++;
        
        if (cutImage == 5)
        {
            subState = 5;
            
            if (money < CHERRY_GOAL)
                scrMessageSet(scrString("ending_3"));
            else
                scrMessageSet(scrString("ending_3b"));
            
            scrMessageInsertBreaks(352);
        }
    }
}
else if (subState == 5)
{
    if (textMessagePos >= textMessageLength && fire2pressed)
    {
        scrMessageSet("");
        stateTimer = 0;
        subState = 7;
    }
    else if (fire2pressed)
    {
        textMessagePos = textMessageLength;
    }
}
else if (subState == 6)
{
    stateTimer++;
    
    if (stateTimer >= 64)
    {
        stateTimer = 0;
        cutImage++;
        
        if (cutImage == 7)
            subState = 7;
    }
}
else if (subState == 7)
{
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        style = 2;
        scrollX = 216;
        scrollLines = 28;
        scrollMax = scrollLines;
        scrollSpeed = 0.15;
        
        for (var n = 0; n < scrollLines; n++)
            strScroll[n] = scrStringManual("game_credits_30_" + string(n + 1), 0);
    }
    
    subState = 8;
}
else if (subState == 8)
{
    if (!verify(oDCut))
    {
        muteBGM();
        scrExitToTitleScreen();
    }
}
