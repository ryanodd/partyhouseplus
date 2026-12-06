if (autoScroll)
{
    set_xview(camera_get_view_x(view_get_camera(0)) + 1);
    
    with (o09_SpikeRoller)
        x++;
    
    alarm[2] = 2;
}
