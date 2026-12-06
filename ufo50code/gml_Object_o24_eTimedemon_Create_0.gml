event_inherited();
activeState = STATE_ACTIVE;
scoreValue = 0;
image_speed = 0.25;
var _x = camera_get_view_x(view_get_camera(0)) + 192 + scrIRandomRange(-40, 40);
var _y = camera_get_view_y(view_get_camera(0)) + 108 + scrIRandomRange(-40, 40);
direction = point_direction(x, y, _x, _y);
speed = 1.5;
type = 0;
