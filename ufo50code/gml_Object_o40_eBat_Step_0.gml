if (state == 0)
{
    if (t++ >= 40)
    {
        t = 0;
        
        if (abs(y - 8 - (round((y - 8) / 16) * 16)) < 2)
        {
            direction += (scrIRandomRange(-3, 3) * 45);
            x = round(x / 8) * 8;
            y = round(y / 8) * 8;
        }
    }
}

var x1 = camera_get_view_x(view_get_camera(0)) + 64 + 8;
var x2 = (camera_get_view_x(view_get_camera(0)) + 384) - 64 - 8;
var y1 = camera_get_view_y(view_get_camera(0)) + 16 + 8;
var y2 = (camera_get_view_y(view_get_camera(0)) + 216) - 16 - 8;

if (x <= x1)
{
    x = x1;
    hspeed *= -1;
    t = 0;
}
else if (x >= x2)
{
    x = x2;
    hspeed *= -1;
    t = 0;
}

if (y <= y1)
{
    y = y1;
    vspeed *= -1;
    t = 0;
}
else if (y >= y2)
{
    y = y2;
    vspeed *= -1;
    t = 0;
}
