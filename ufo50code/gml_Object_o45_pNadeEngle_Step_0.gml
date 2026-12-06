if (vspeed < 8 && y < targetY)
    vspeed += 0.5;
else if (vspeed < 8 && y < (camera_get_view_y(view_get_camera(0)) + 96))
    vspeed += 0.5;

distX = abs(x - targetX);

if (distX < 8)
    hspeed = approach(hspeed, 0, 0.5);
else if (distX < 16)
    hspeed = approach(hspeed, 0, 0.25);
else if (distX < 32)
    hspeed = approach(hspeed, 0, 0.2);
else if (distX < 64)
    hspeed = approach(hspeed, 0, 0.1);
else
    hspeed = approach(hspeed, 0, 0.01);

if (vspeed > 0 && y > targetY)
{
    instance_create(x, y, o45_pBombRadius);
    instance_create(x, y, o45_ExplosionGen);
    instance_destroy();
}
