if (job > 0)
{
    futureState = STATE_LEVEL_GEN;
    exit;
}

if (subState == 0)
{
    subState = 1;
    scrBGM(bgm20_intro);
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        style = 2;
        scrollX = 96;
        scrollX = 192;
        scrollLines = 25;
        scrollCentered = true;
        skippable = true;
        n = 0;
        
        if (other.numPlayers == 1)
        {
            var str = scrString("intro_101");
            var strArray = string_line_breaks(str, 24, 0);
            
            for (var i = 0; i < array_length(strArray); i++)
            {
                strScroll[n] = string_even(strArray[i], 1);
                n++;
            }
            
            strScroll[n] = "";
            n++;
            strScroll[n] = "";
            n++;
            str = scrString("intro_102");
            strArray = string_line_breaks(str, 24, 0);
            
            for (var i = 0; i < array_length(strArray); i++)
            {
                strScroll[n] = string_even(strArray[i], 1);
                n++;
            }
            
            strScroll[n] = "";
            n++;
            strScroll[n] = "";
            n++;
            str = scrString("intro_103");
            strArray = string_line_breaks(str, 24, 0);
            
            for (var i = 0; i < array_length(strArray); i++)
            {
                strScroll[n] = string_even(strArray[i], 1);
                n++;
            }
            
            strScroll[n] = "";
            n++;
            strScroll[n] = "";
            n++;
            str = scrString("intro_104");
            strArray = string_line_breaks(str, 24, 0);
            
            for (var i = 0; i < array_length(strArray); i++)
            {
                strScroll[n] = string_even(strArray[i], 1);
                n++;
            }
            
            strScroll[n] = "";
            n++;
            strScroll[n] = "";
            n++;
            scrollLines = n;
            scrollMax = scrollLines;
        }
        
        if (other.numPlayers == 2)
        {
            var str = scrString("intro_201");
            var strArray = string_line_breaks(str, 24, 0);
            
            for (var i = 0; i < array_length(strArray); i++)
            {
                strScroll[n] = string_even(strArray[i], 1);
                n++;
            }
            
            strScroll[n] = "";
            n++;
            strScroll[n] = "";
            n++;
            str = scrString("intro_202");
            strArray = string_line_breaks(str, 24, 0);
            
            for (var i = 0; i < array_length(strArray); i++)
            {
                strScroll[n] = string_even(strArray[i], 1);
                n++;
            }
            
            strScroll[n] = "";
            n++;
            strScroll[n] = "";
            n++;
            str = scrStringExt("intro_203", other.POINT_GOAL_2P, 0, 0);
            strArray = string_line_breaks(str, 24, 0);
            
            for (var i = 0; i < array_length(strArray); i++)
            {
                strScroll[n] = string_even(strArray[i], 1);
                n++;
            }
            
            strScroll[n] = "";
            n++;
            strScroll[n] = "";
            n++;
            str = scrString("intro_204");
            strArray = string_line_breaks(str, 24, 0);
            
            for (var i = 0; i < array_length(strArray); i++)
            {
                strScroll[n] = string_even(strArray[i], 1);
                n++;
            }
            
            strScroll[n] = "";
            n++;
            strScroll[n] = "";
            n++;
            scrollLines = n;
            scrollMax = scrollLines;
        }
    }
}

if (subState == 1)
{
    if (!ver(oDCut))
    {
        muteBGM();
        subState = 2;
    }
}

if (subState == 2)
{
    if (tBlackScreen++ >= 30)
        futureState = STATE_LEVEL_GEN;
}
