event_inherited();

if (state < 0)
    exit;

if (photoed == true)
    exit;

if (state == 0)
{
    if (scr46_eEnter(0, 0.9) == 1)
        state = 1;
}
else if (state == 1)
{
    if (t < 10)
    {
        t++;
    }
    else
    {
        t = 0;
        
        for (i = -1; i < 2; i++)
        {
            var bullet = instance_create(x - 10, y, o46_eBullet1);
            bullet.direction = 180 + (20 * i);
            bullet.speed = 2;
        }
        
        state++;
    }
}
else if (state == 2)
{
    if (t < 10)
    {
        t++;
    }
    else
    {
        t = 0;
        state++;
    }
}
else if (state == 3)
{
    if (speed < 3)
        speed += 0.02;
}

if (x < (camera_get_view_x(view_get_camera(0)) - 16))
    instance_destroy();
