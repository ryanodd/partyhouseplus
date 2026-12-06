var _cont = true;

with (o45__EnemyMoveable)
{
    if (scrOnScreenEx(16))
    {
        _cont = false;
        other.x = x;
        other.y = y;
        break;
    }
}

if (_cont)
{
    visible = true;
}
else
{
    xstart = x;
    ystart = y;
    collectible = false;
    exit;
}

if (interp >= 1)
{
    collectible = true;
    y = camera_get_view_y(view_get_camera(0)) + 162 + lengthdir_x(2, interp++ * 5);
    exit;
}

interp = min(interp + 0.02, 1);
x = lerp(xstart, camera_get_view_x(view_get_camera(0)) + 192, interp);
y = lerp(ystart, camera_get_view_y(view_get_camera(0)) + 162, interp) + lengthdir_y(96, interp * 180);
