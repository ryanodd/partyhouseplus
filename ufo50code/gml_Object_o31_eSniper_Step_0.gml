if (state == 0)
{
    var _trig = false;
    
    with (o31_Mas)
    {
        if (cameraMode == UnknownEnum.Value_0 && yCam == camera_get_view_y(view_get_camera(0)))
        {
            _trig = true;
            break;
        }
        
        if (cameraMode == UnknownEnum.Value_2 && other.xAim > (camera_get_view_x(view_get_camera(0)) + 64))
        {
            _trig = true;
            break;
        }
        
        if (cameraMode == UnknownEnum.Value_3 && other.xAim < ((camera_get_view_x(view_get_camera(0)) + 384) - 64))
        {
            _trig = true;
            break;
        }
    }
    
    if (_trig)
    {
        visible = true;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 90)
    {
        t = 0;
        var p = scr31_pFind(x + xCenter, y + yCenter, 0);
        
        if ((x + xCenter) >= (camera_get_view_x(view_get_camera(0)) + 64) && (x + xCenter) <= (camera_get_view_x(view_get_camera(0)) + 320) && p != -1)
        {
            if (p.y > (yAim + 32))
            {
                image_index = 1;
                invincible = 0;
                shotNum = scrIRandomRange(1, 3);
                state = 2;
            }
        }
    }
}
else if (state == 2)
{
    t = ++t % 20;
    
    if (t == 0)
    {
        if (step < shotNum)
        {
            step++;
            var p = scr31_pFind(x + xCenter, y + yCenter, 0);
            
            if (p != -1)
            {
                with (o31_Mas)
                    scrSfx(soundSniperShoot, 50, false, false);
                
                var bdir = point_direction(xAim, yAim, p.x, p.y - 8);
                bdir += scrIRandomRange(-15, 15);
                bdir = scrQuantize(bdir, 5);
                bdir = clamp(bdir, 200, 340);
                var bullet = instance_create(xAim, yAim, o31_eBullet2);
                bullet.direction = bdir;
                bullet.speed = 2;
            }
        }
        else
        {
            step = 0;
            invincible = 1;
            image_index = 0;
            state = 1;
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_2 = 2,
    Value_3
}
