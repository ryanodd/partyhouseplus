if (state == 90)
{
    if (t++ >= 90)
    {
        t = 0;
        
        if (global.g24_score < CHERRY_SCORE_TIER)
        {
            endingType = 0;
            scrWin(global.GOLD_WIN);
        }
        else
        {
            endingType = 1;
            scrWin(global.CHERRY_WIN);
        }
        
        state = 91;
    }
}
else if (state == 91)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        scrSaveGame(0);
        var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            depth = -1000;
            style = 2;
            scrollX = 192;
            scrollLines = 40;
            scrollMax = scrollLines;
            scrollCentered = true;
            scrollSpeed = 0.2;
            
            for (var n = 0; n < scrollLines; n++)
            {
                strScroll[n] = scrStringManual("game_credits_24_" + string(n + 1), 0);
                strScroll[n] = string_even(strScroll[n], 3);
            }
        }
        
        state = 92;
    }
}
else if (state == 92)
{
    if (!verify(oDCut))
    {
        scrHighscore(global.currGameID, global.g24_score, -1);
        scrExitToTitleScreen();
    }
}
