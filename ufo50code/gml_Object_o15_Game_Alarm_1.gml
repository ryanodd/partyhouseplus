var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

if (_yv < 1592)
{
    alarm[1] = -1;
}
else if (level == 3 && !instance_exists(o15_Squid) && _yv < (room_height - 432))
{
    instance_create(_xv + 48 + (rand(0, 18) * 16), _yv + 16, o15_SquidGen);
    alarm[1] = 360;
}
else
{
    alarm[1] = 1;
}
