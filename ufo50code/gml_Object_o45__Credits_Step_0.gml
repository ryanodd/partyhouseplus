if (state == 0)
{
    state += 1;
}
else if (state == 1)
{
    miscCount = 120;
    state += 1;
}
else if (state == 2)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            style = 3;
            fontType = 1;
            fontHeight = 16;
            scrollLines = 50;
            scrollMax = scrollLines;
            scrollSpeed = 30;
            textFadeSpeed = 10;
            yShift = -56;
            textLingerTime = 200;
            
            for (var n = 0; n < scrollLines; n++)
            {
                strScroll[n] = scrStringManual("game_credits_45_" + string(n + 1), 0);
                strScroll[n] = string_even(strScroll[n], 3);
            }
        }
        
        state += 1;
    }
}
else if (state == 3)
{
    if (!instance_exists(oDCut))
    {
        instance_create(camera_get_view_x(view_get_camera(0)) + 184, camera_get_view_y(view_get_camera(0)) + 64, o45_cutEndFin);
        state += 1;
    }
}
