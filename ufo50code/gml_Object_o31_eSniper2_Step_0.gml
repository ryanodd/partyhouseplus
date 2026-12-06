depth = -((y + 16) - camera_get_view_y(view_get_camera(0)));

if (tStun > 0)
{
    tStun--;
    exit;
}

if (state == 1)
{
    if (t < 90)
    {
        t++;
    }
    else
    {
        t = 0;
        var p = scr31_pFind(x, y, 0);
        
        if (x >= (camera_get_view_x(view_get_camera(0)) + 64) && x <= (camera_get_view_x(view_get_camera(0)) + 320) && y > camera_get_view_y(view_get_camera(0)) && p != -1)
        {
            image_index = 1;
            invincible = 0;
            shotNum = scrChoose(1, 2);
            state = 2;
        }
    }
}
else if (state == 2)
{
    if (t < 20)
    {
        t++;
    }
    else
    {
        t = 0;
        
        if (step < shotNum)
        {
            step++;
            var p = scr31_pFind(x, y, 0);
            
            if (p != -1)
            {
                var bomb = instance_create(xAim, yAim, o31_eBomb);
                bomb.dir = round(point_direction(xAim, yAim, p.x, p.y - 8) + scrIRandomRange(-60, 60));
                bomb.mSpeed = scrRandomRange(0.4, 0.8);
            }
        }
        else
        {
            step = 0;
            invincible = 2;
            image_index = 0;
            state = 1;
        }
    }
}
