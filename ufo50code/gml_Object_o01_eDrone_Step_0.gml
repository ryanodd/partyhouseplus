event_inherited();

if (!scrOnScreenEx(32))
{
    speed = 0;
    exit;
}

if (state == 0)
{
    if (instance_exists(o01__Player))
    {
        if ((flyMode == 0 && abs(x - o01__Player.x) < 64) || (flyMode == 1 && abs(y - o01__Player.y) < 64))
            state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 60)
    {
        t = 0;
        speed = 1;
        
        if (instance_exists(o01__Player))
            direction = round(point_direction(x, y, o01__Player.x, o01__Player.y + 16) / 20) * 20;
        
        image_speed = 0.5;
        image_index = floor(image_index);
        state = 2;
    }
}
else if (state == 2)
{
    if (t++ >= 120)
    {
        t = 0;
        speed = 0;
        image_speed = 0.2;
        image_index = floor(image_index);
        state = 1;
    }
}

if (instance_place(x + hspeed, y, obj_floor))
    hspeed = 0;

if (instance_place(x, y + vspeed, obj_floor))
    vspeed = 0;
