depth = -(y - camera_get_view_y(view_get_camera(0)));

if (tStun > 0)
{
    tStun--;
    exit;
}

if (state == 0)
{
    t = ++t % 6;
    
    if (t == 0)
    {
        x += (8 * fdir);
        image_index = ++image_index % 3;
        step = ++step % 3;
        
        if (step == 0)
        {
            pos += fdir;
            
            if (pos > 4)
                fdir = -1;
            else if (pos < 1)
                fdir = 1;
            
            if (y > (camera_get_view_y(view_get_camera(0)) - 8))
            {
                state = scrChoose(0, 0, 0, 1);
                
                if (state == 1)
                    image_index = 3;
            }
            else
            {
                state = 0;
            }
        }
    }
}
else if (state == 1)
{
    t = ++t % 15;
    
    if (t == 0)
    {
        with (o31_Mas)
            scrSfx(soundCrabberShoot, 50, false, false);
        
        if (pos == 0)
            fdir = 1;
        else if (pos == 5)
            fdir = -1;
        else
            fdir = scrChoose(-1, 1);
        
        for (var i = -1; i < 2; i++)
        {
            var bullet = instance_create(x, y + 8, o31_eBullet2);
            bullet.direction = 270 + (30 * i);
            bullet.speed = 2;
        }
        
        image_index = 4;
        state = 2;
    }
}
else if (state == 2)
{
    t++;
    
    if (t == 30)
        image_index = 0;
    
    if (t >= 90)
    {
        t = 0;
        image_index = 0;
        state = 0;
    }
}
