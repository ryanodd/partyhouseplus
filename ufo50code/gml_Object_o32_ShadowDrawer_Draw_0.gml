var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

with (o32_Ramp)
{
    if (scr32_OnScreen(16, x, y, _xv, _yv))
        scr32_DrawWrapped(sprite_index, image_index, x, y, 1, 1, _xv, _yv);
}

if (global.halfTime)
{
    with (o32_Player)
    {
        if (zHeight > groundLevel && groundLevel >= 0)
        {
            var _x = round(x);
            var _y = round(y);
            scr32_DrawWrapped(s32_FxShadow, 1, _x, _y, 1, 1, _xv, _yv);
        }
    }
    
    with (o32_Powerup)
    {
        if (!collected)
        {
            var _x = x + 8;
            var _y = y + 8;
            
            if (overWater)
                _y += 32;
            
            scr32_DrawWrapped(s32_FxShadow, 1, _x, _y, 1, 1, _xv, _yv);
        }
    }
    
    with (o32_GeneralObject)
    {
        if (shadow > 0)
        {
            var _x = round(x);
            var _y = round(y - zGround);
            scr32_DrawWrapped(s32_FxShadow, 0, _x, _y, 1, 1, _xv, _yv);
        }
    }
    
    with (o32_eUFOInvader)
    {
        var _x = round(x);
        var _y = round(y);
        scr32_DrawWrapped(s32_FxShadow, 2, _x, _y - zGround, 1, 1, _xv, _yv);
    }
    
    with (o32_eUFOInvaderSmall)
    {
        var _x = round(x);
        var _y = round(y - zGround);
        scr32_DrawWrapped(s32_FxShadow, 1, _x, _y, 1, 1, _xv, _yv);
    }
}

with (o32_Hydrant)
    scr32_DrawWrapped(sprite_index, image_index, x, y, 1, 1, _xv, _yv);

with (o32_eCarTraffic)
{
    var _xface = 1;
    
    if (dir == 180)
        _xface = -1;
    
    var _img;
    
    if (dir == 0)
        _img = myCar;
    else if (dir == 90)
        _img = (myCar * 2) + 1;
    else if (dir == 180)
        _img = myCar;
    else
        _img = myCar * 2;
    
    if (flip)
    {
        if (dir == 0)
            _xface *= -1;
        else if (dir == 90)
            _img--;
        else if (dir == 180)
            _xface *= -1;
        else if (dir == 270)
            _img++;
    }
    
    var _x = floor(x);
    var _y = floor(y);
    scr32_DrawWrapped(sprite_index, _img, _x, _y, _xface, 1, _xv, _yv);
}
