xx += xsp;
yy += ysp;
x = round(xx);
y = round(yy);

if (ysp < 1.5)
{
    ysp += 0.2;
    ysp = min(ysp, 1.5);
}

if (abs(xsp) > 0.1)
    xsp *= 0.97;
else
    xsp = 0;

if (t++ >= 180)
{
    instance_destroy();
    exit;
}

if (y > (camera_get_view_y(view_get_camera(0)) + 216))
{
    instance_destroy();
    exit;
}
