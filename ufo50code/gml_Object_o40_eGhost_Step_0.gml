sine += 3;

if (sine > 360)
    sine -= 360;

ySpeed = sin(degtorad(sine));
y += ySpeed;
x += (face * (1/3));

if (x < (camera_get_view_x(view_get_camera(0)) - 16) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 16))
    instance_destroy();
