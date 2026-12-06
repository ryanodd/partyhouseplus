if (y < (camera_get_view_y(view_get_camera(0)) - 32))
    instance_destroy();

if (state == 0)
{
    hspeed -= hspeedChange;
    
    if (hspeed <= -4)
        state = 1;
}
else
{
    hspeed += hspeedChange;
    
    if (hspeed >= 4)
        state = 0;
}

vspeed = approach(vspeed, -8, 0.05);
