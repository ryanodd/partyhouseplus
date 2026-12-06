if (o09__Game.sector != 4)
    exit;

if (calledMinions)
    exit;

var _yv = camera_get_view_y(view_get_camera(0));

if (y > _yv && y < (_yv + 216))
{
    alarm[10] = 120;
    calledMinions = true;
}
