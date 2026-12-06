if (!active)
    exit;

if (!visible)
    exit;

if (state == 0)
{
    if ((++t % 60) == 0)
    {
        ysp = -yspMax;
        state = 1;
    }
}
else if (state == 1)
{
    ysp += 0.1;
    ysp = min(ysp, yspMax);
    y += ysp;
    
    if (ysp > 0)
    {
        var _waterNow = instance_place(x, y, o23_Water);
        var _waterPrev = instance_place(xprevious, yprevious, o23_Water);
        
        if (verify(_waterNow) && !verify(_waterPrev))
        {
            if (x > (camera_get_view_x(view_get_camera(0)) - 16) && x < (camera_get_view_x(view_get_camera(0)) + 384))
            {
                with (o23_Mas)
                    scrSfx(soundWaterSplash, 30, false, false);
            }
            
            var _fx = scrFX(s23_SplashBShort, 1/3, x - 8, _waterNow.y - 24);
            _fx.depth = 10;
            _fx = scrFX(s23_SplashBShort, 1/3, x + 8, _waterNow.y - 24);
            _fx.depth = 10;
        }
        else if (!verify(_waterNow) && verify(_waterPrev))
        {
            var _fx = scrFX(s23_SplashB, 1/3, x, _waterPrev.y - 32);
            _fx.depth = 10;
        }
    }
    
    if (y >= ystart)
    {
        y = ystart;
        state = 0;
    }
}
