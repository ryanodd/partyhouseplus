event_inherited();

if (state < 0)
    exit;

var aste = instance_place(x, y, o46_eAsteroid);

if (aste)
{
    with (aste)
    {
        scr46_FxPuff(x, y, 0);
        instance_destroy();
    }
}

if (photoed)
    exit;

tImg += 0.25;

if (tImg >= 2)
    tImg -= 2;

if (state == 0)
{
    x = camera_get_view_x(view_get_camera(0)) - 20;
    
    if (t++ == 60)
    {
        speed = 0.6;
        state++;
    }
}
else if (state == 1)
{
    if (speed < 4)
        speed += 0.2;
    else if (trick)
        state++;
    
    if (x > (camera_get_view_x(view_get_camera(0)) + 416))
        instance_destroy();
}
else if (state == 2)
{
    if (t < 6)
        t++;
    else
        speed -= 0.035;
}
