event_inherited();
depth = 200;
type = 11;
direction = 225;
speed = 0;
speedMax = 1;

if (y > (camera_get_view_y(view_get_camera(0)) + 108))
    state = 0;
else
    state = 1;

image_speed = 0.2;
