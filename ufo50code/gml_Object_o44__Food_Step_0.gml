if (cookFx)
{
    xOffset = scrChoose(-1, 0, 1);
    
    if (t == 0)
        scrSfx(sfx_charge03, 70);
    
    if (t++ >= 30)
    {
        scrSfx(sfx_explosion04b, 71);
        var dir = scrIRandomRange(0, 23) * 15;
        
        for (var i = 0; i < 3; i++)
        {
            var dir2 = dir + (i * 120) + (scrIRandomRange(-3, 3) * 10);
            var xx = x + 8 + lengthdir_x(14, dir2);
            var yy = y + 8 + lengthdir_y(14, dir2);
            var fx = scrFX(sFX_StarRotate, 0.5, xx, yy);
            fx.direction = dir2;
            fx.speed = 1/3;
            fx.depth = depth - 16;
        }
        
        cookFx = false;
    }
}

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 16;
