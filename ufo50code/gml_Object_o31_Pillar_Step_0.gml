if (state == 0)
{
    if (place_meeting(x + 16, y, oBlockPar))
        face = -1;
    else
        face = 1;
    
    state = 1;
}
else if (state == 1)
{
    var p = scr31_pFind(x + 8, y + 64, 1);
    
    if (p != -1)
    {
        if (abs(y - p.y) < 112)
        {
            image_index++;
            depth = camera_get_view_y(view_get_camera(0)) - y;
            state = 2;
        }
    }
}
else if (state == 2)
{
    t = ++t % 4;
    
    if (t == 0)
    {
        image_index++;
        
        if (step++ == 1)
        {
            with (o31_Mas)
            {
                scrSfx(soundPillarFall, 80);
                screenshake = true;
            }
            
            depth = 90;
            
            if (face == 1)
            {
                wall = instance_create(x + 16, y + 32, o31_SoftWall);
                wall.image_xscale = 4;
                
                for (var i = 0; i < 8; i++)
                {
                    var _x = x + 16 + (i * 8) + scrIRandomRange(-8, 8);
                    var _y = y + 56 + scrChoose(-16, 16);
                    var fx = scrFX(s31_FxPuffB, 0.5, _x, _y);
                    fx.direction = scrIRandom(7) * 45;
                    fx.speed = 1;
                    fx.image_index = 2;
                    fx.depth = depth - 10;
                }
            }
            else
            {
                wall = instance_create(x - 64, y + 32, o31_SoftWall);
                wall.image_xscale = 4;
                
                for (var i = 0; i < 8; i++)
                {
                    var _x = (x - 64) + (i * 8) + scrIRandomRange(-8, 8);
                    var _y = y + 56 + scrChoose(-16, 16);
                    var fx = scrFX(s31_FxPuffB, 0.5, _x, _y);
                    fx.direction = scrIRandom(7) * 45;
                    fx.speed = 1;
                    fx.image_index = 2;
                    fx.depth = depth - 10;
                }
            }
            
            state = 3;
        }
    }
}
else if (state == 3)
{
    t++;
    
    if (t == 10)
    {
        with (o31_Mas)
            screenshake = false;
    }
    
    if (t >= 180)
    {
        with (wall)
            instance_destroy();
        
        instance_destroy();
    }
}
