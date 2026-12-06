if (!free)
    exit;

if (vspeed < 0.7)
{
    vspeed += 0.05;
    vspeed = min(vspeed, 0.7);
}

if (abs(hspeed) > 0.1)
    hspeed *= 0.98;
else
    hspeed = 0;

if (sfact < 0.3)
    sfact += 0.005;

sine += 7;
sine = scrWrap(sine, 360);
x += (dsin(sine) * sfact);

if (y > (camera_get_view_y(view_get_camera(0)) + 216))
    instance_destroy();
