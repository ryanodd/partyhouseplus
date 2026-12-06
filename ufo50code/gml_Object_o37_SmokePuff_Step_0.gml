hspeed = sin(degtorad(miscCount)) * 0.5;
vspeed = -1;
miscCount += 1;

if (y < (camera_get_view_y(view_get_camera(0)) - 32))
    instance_destroy();
