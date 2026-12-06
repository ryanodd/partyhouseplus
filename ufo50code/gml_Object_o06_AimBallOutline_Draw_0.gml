with (o06_AimBall)
{
    if (id == other.id)
        exit;
    
    if (!drawLaunch)
    {
        draw_sprite(s06_AimBallOutline, 1, round(x), round(y));
    }
    else
    {
        for (var i = 0; i < dotCount; i++)
        {
            var _dot = dots[i];
            
            if (_dot.sprite != s06_AimBall)
                continue;
            
            draw_sprite_ext(s06_AimBallOutline, _dot.frame, _dot.x, _dot.y - _dot.z, 1, 1, 0, c_white, 1);
        }
    }
}
