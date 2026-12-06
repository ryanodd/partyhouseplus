with (o06_AimBall)
{
    if (!drawLaunch)
        exit;
    
    for (var i = 0; i < dotCount; i++)
    {
        var _dot = dots[i];
        draw_sprite_ext(_dot.sprite, _dot.frame, _dot.x, _dot.y + 2, 1, 1, 0, c_black, 1);
    }
}
