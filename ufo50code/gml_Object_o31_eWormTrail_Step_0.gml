depth = -(y - camera_get_view_y(view_get_camera(0)));

if (burrow)
{
    tDust = ++tDust % 15;
    
    if (tDust == 0)
    {
        var _x = x + scrIRandomRange(-4, 4);
        var _y = y + scrIRandomRange(-4, 4);
        scrFX(s31_FxPuffB, 0.5, _x, _y);
    }
}

life = 100;
