ysp += 0.05;
xx += xsp;
yy += ysp;
x = round(xx);
y = round(yy);

if (y > (camera_get_view_y(view_get_camera(0)) + 224 + 16))
    instance_destroy();
