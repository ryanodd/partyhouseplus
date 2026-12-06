if (subState == 0)
{
    subState = 1;
    
    if (timeReversed)
    {
        var currTime = (clockHour * 3600) + (clockMin * 60) + clockSec;
        var cherryTime = (cherryHour * 3600) + (cherryMin * 60) + cherrySec;
        
        if (currTime < cherryTime)
        {
            cherryHour = clockHour;
            cherryMin = clockMin;
            cherrySec = clockSec;
        }
        
        scrWin(2);
    }
    else
    {
        var currTime = (clockHour * 3600) + (clockMin * 60) + clockSec;
        var goldTime = (goldHour * 3600) + (goldMin * 60) + goldSec;
        
        if (currTime < goldTime)
        {
            goldHour = clockHour;
            goldMin = clockMin;
            goldSec = clockSec;
        }
        
        scrWin(1);
    }
    
    eventTracker[EVENT_EARNED_GOLD] = true;
    scrSaveGame(2);
    
    with (o41_Mini)
        instance_destroy();
    
    with (o41_Max)
        instance_destroy();
    
    blackScreen = true;
    endingImage = 0;
}

if (subState == 1)
{
    subState = 2;
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        style = 3;
        fontType = 1;
        fontHeight = 16;
        textAdvance = 5;
        scrollLines = 45;
        scrollMax = scrollLines;
        textLingerTime = 180;
        yShift = -8;
        
        for (var n = 0; n < scrollLines; n++)
        {
            strScroll[n] = scrStringManual("game_credits_41_" + string(n + 1), 0);
            strScroll[n] = string_even(strScroll[n], 0);
        }
    }
    
    scrBGM(bgm41_end, true);
}

if (subState == 2)
{
    if (!verify(oDCut))
        subState = 3;
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        stateTimer = 0;
        endingImage++;
        
        if (endingImage == 2)
            subState = 4;
    }
}

if (subState == 4)
{
    subState = 5;
    var endingText = scrStringExt("the_end", 0, 42, 4);
    endingText = string_pad(endingText, 48);
    scrMessageSet(endingText);
}

if (subState == 5)
{
    if (fire2pressed && textMessagePos >= textMessageLength)
    {
        scrMessageSet("");
        subState = 6;
        endingImage++;
    }
}

if (subState == 6)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        stateTimer = 0;
        endingImage++;
        
        if (endingImage >= 4)
            scrExitToTitleScreen();
    }
}
