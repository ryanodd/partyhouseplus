depth = -300;
type = 0;
small = false;

if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 32))
    x = (camera_get_view_x(view_get_camera(0)) + 384) - rand(32, 48);

val = 0;
origY = y;
delay = 1;
createPow = false;
vspeed = -4;
alarm[0] = 60;
