event_inherited();

if (state == -99)
{
    sprite_index = s45_hux_Semi;
    direction = 180;
    speed = 2;
    
    if (x > (camera_get_view_x(view_get_camera(0)) - 384))
        alarm[10] = 100;
    
    exit;
}
else if (state == 0)
{
    direction = 180;
    
    if (x < (camera_get_view_x(view_get_camera(0)) - 64) && y < (camera_get_view_y(view_get_camera(0)) + 129.6))
        direction = 200;
    
    if (x > (camera_get_view_x(view_get_camera(0)) + 307.20000000000005))
        speed = 1;
    else
        speed = approach(speed, 0.2, 0.01);
}
