var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (type == 0 && x < (_xview - 16))
    instance_destroy();
else if (type == 1 && y > (_yview + 216 + 16))
    instance_destroy();
else if (type == 2 && x > (_xview + 384 + 16))
    instance_destroy();
else if (y < (_yview - 16))
    instance_destroy();
