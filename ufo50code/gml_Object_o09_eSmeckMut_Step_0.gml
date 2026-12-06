var _xv = camera_get_view_x(view_get_camera(0));

if (x < (_xv + 16))
    x += 1;
else if (x > ((_xv + 384) - 16))
    x -= 1;
