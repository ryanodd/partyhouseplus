if (subState == 0)
{
    scrBGM(bgm29_ending);
    subState = 1;
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        style = 2;
        scrollX = 192;
        scrollLines = 35;
        scrollCentered = true;
        scrollMax = scrollLines;
        
        for (var n = 0; n < scrollLines; n++)
        {
            strScroll[n] = scrStringManual("game_credits_29_" + string(n + 1), 0);
            strScroll[n] = string_even(strScroll[n], 3);
        }
    }
}

if (subState == 1)
{
    if (!instance_exists(oDCut))
        scrExitToTitleScreen();
}
