if (state == 0 && sprite_index == s08_EndCut01)
{
    state = 1;
    miscCount = 60;
}
else if (state == 2 && sprite_index == s08_EndCut02)
{
    state = 3;
    miscCount = 120;
}
else if (state == 4 && sprite_index == s08_EndCut03)
{
    state = 5;
    miscCount = 120;
}
else if (state == 6 && sprite_index == s08_EndCut04)
{
    state = 7;
    miscCount = 180;
    obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o08_DCut);
    
    with (obj)
    {
        style = 3;
        fontType = 1;
        fontHeight = 16;
        scrollLines = 45;
        scrollMax = scrollLines;
        yShift = -28;
        textLingerTimer = 180;
        n = 0;
        
        for (i = 0; i < scrollLines; i++)
        {
            strScroll[n] = scrStringManual("game_credits_8_" + string(n + 1), 0);
            strScroll[n] = string_even(strScroll[n], 3);
            n++;
        }
    }
}
