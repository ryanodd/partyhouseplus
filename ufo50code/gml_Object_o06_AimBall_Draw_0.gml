if (!drawLaunch)
{
    draw_sprite(s06_AimBall, 1, round(x), round(y));
}
else
{
    for (var i = 0; i < dotCount; i++)
    {
        var _dot = dots[i];
        
        if (_dot.height == 1)
            draw_sprite_ext(_dot.sprite, _dot.frame, _dot.x, _dot.y + 2, 1, 1, 0, c_black, 1);
    }
    
    for (var i = 0; i < dotCount; i++)
    {
        var _dot = dots[i];
        draw_sprite(_dot.sprite, _dot.frame, _dot.x, _dot.y - _dot.z);
    }
}
