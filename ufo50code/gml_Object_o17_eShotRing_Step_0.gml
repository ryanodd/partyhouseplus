if (t > 0)
{
    t--;
    
    if (t == 0)
        extendedRange = false;
}

if (vspeed > 0 && y > ((camera_get_view_y(view_get_camera(0)) + 216) - 4))
{
    scrSfx(sfx_land00, 40);
    t = 16;
    bounce = true;
    vspeed *= -1;
    sprite_index = s17_eShotRing2;
}

if (!bounce)
{
    if ((hspeed < 0 && x < (camera_get_view_x(view_get_camera(0)) + 4)) || (hspeed > 0 && x > ((camera_get_view_x(view_get_camera(0)) + 384) - 4)))
        hspeed *= -1;
}
