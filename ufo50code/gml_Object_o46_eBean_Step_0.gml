event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (state == 0)
{
    x = scrIRandomRange(camera_get_view_x(view_get_camera(0)) + 32, (camera_get_view_x(view_get_camera(0)) + 384) - 32);
    y = camera_get_view_y(view_get_camera(0));
    var dirOff = scrIRandomRange(0, 5) * 10;
    
    if (x < (camera_get_view_x(view_get_camera(0)) + 192))
        direction = 270 + dirOff;
    else
        direction = 270 - dirOff;
    
    speed = rand(10, 20) * 0.1;
    state++;
}

if (instance_place(x, y, oBlockPar))
{
    scr46_FxPuff(x, y, 0);
    instance_destroy();
}
