if (place_meeting(x + hspeed, y, oBlockPar) || (x + hspeed) < (camera_get_view_x(view_get_camera(0)) + 4))
{
    hspeed *= -1;
    bounce++;
}

if (place_meeting(x, y + vspeed, oBlockPar) || (y + vspeed) < (camera_get_view_y(view_get_camera(0)) + 4))
{
    vspeed *= -1;
    bounce++;
}

if (bounce > 3)
    instance_destroy();
