event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (state == 0)
{
    x -= 2;
    
    if (image_index >= 2)
        image_index -= 2;
    
    var pp = scr46_ClosestPlayer(x, y);
    
    if (verify(pp))
    {
        if ((x < (pp.x + 128) || x <= (camera_get_view_x(view_get_camera(0)) + 192)) && x < (camera_get_view_x(view_get_camera(0)) + 320))
        {
            if (!scrOnScreenEx(16))
            {
                instance_destroy();
                exit;
            }
            
            image_speed = 0;
            image_index = 2;
            direction = point_direction(x, y, pp.x, pp.y);
            direction = round((direction - scrIRandomRange(15, 25)) / 10) * 10;
            direction = max(110, min(160, direction));
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (t++ == 10)
    {
        t = 0;
        speed = 5;
        image_index = 3;
        state++;
    }
}
else if (state == 2)
{
    vspeed += 0.08;
}

if (x < camera_get_view_x(view_get_camera(0)))
{
    instance_destroy();
    exit;
}

if (place_meeting(x, y, oBlockPar) || x <= (camera_get_view_x(view_get_camera(0)) + 8))
{
    worth = 0;
    soft = true;
    scr46_eDamage(99, 0);
}
