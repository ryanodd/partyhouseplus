if (state == 0)
{
    if ((x - 8) < ((camera_get_view_x(view_get_camera(0)) + 384) - 32))
    {
        p = scr34_playerfind(x, y);
        
        if (p != -1)
        {
            if (abs(x - p.x) < 80)
                state++;
        }
    }
}
else if (state == 1)
{
    if (tFlash == 0)
        tFlash = 1;
    else
        tFlash = 0;
    
    if (instance_exists(p))
    {
        if (x < p.x)
            face = 1;
        else
            face = -1;
    }
    
    if (t++ >= 30)
    {
        y = yy;
        
        if (instance_exists(p))
            direction = round(point_direction(x, y, p.x, p.y));
        else
            direction = scrIRandomRange(0, 359);
        
        direction = round(direction / 30) * 30;
        speed = 1;
        image_speed = 1/3;
        state++;
    }
}
else if (state == 2)
{
    if (y <= 8 || y >= ((camera_get_view_y(view_get_camera(0)) + 216) - 8) || x < (camera_get_view_x(view_get_camera(0)) + 8) || x > ((camera_get_view_x(view_get_camera(0)) + 384) - 8))
    {
        var pp = scr34_playerfind(x, y);
        
        if (pp != -1)
        {
            for (i = -1; i < 2; i += 2)
            {
                var bullet = instance_create(round(x), round(y), o34_eBullet3);
                bullet.direction = round(point_direction(x, y, pp.x, pp.y) / 30) * 30;
                bullet.direction += i * 15;
                bullet.speed = 2;
                bullet.timer = 90;
                bullet.sprite_index = s34_eBullet4;
                bullet.image_speed = 0.5;
            }
        }
        
        instance_destroy();
    }
}
