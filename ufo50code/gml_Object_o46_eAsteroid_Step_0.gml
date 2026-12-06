event_inherited();

if (state < 0)
    exit;

if (photoed == true)
    exit;

if (state == 0)
{
    var dirOff = scrIRandomRange(1, 8) * 2;
    
    if (y < (camera_get_view_y(view_get_camera(0)) + 108))
        direction = 180 + dirOff;
    else
        direction = 180 - dirOff;
    
    speed = scrRandomRange(2.5, 3);
    state++;
}

if (instance_place(x, y, oBlockPar))
{
    scr46_FxPuff(x, y, 0);
    instance_destroy();
    exit;
}
