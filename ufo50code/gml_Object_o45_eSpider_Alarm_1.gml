if ((x > camera_get_view_x(view_get_camera(0)) && x < (camera_get_view_x(view_get_camera(0)) + 384) && y > camera_get_view_y(view_get_camera(0)) && y < (camera_get_view_y(view_get_camera(0)) + 216)) && hp > 0 && sleepCount == 0)
{
    with (scrCreateBullet(o45_guin_SpiderVision, x, y, 0, 0, 0, 16))
        owner = other.id;
    
    with (scrCreateBullet(o45_guin_SpiderVision, x, y, 90, 0, 0, 16))
        owner = other.id;
    
    with (scrCreateBullet(o45_guin_SpiderVision, x, y, 180, 0, 0, 16))
        owner = other.id;
    
    with (scrCreateBullet(o45_guin_SpiderVision, x, y, 270, 0, 0, 16))
        owner = other.id;
}

alarm[1] = floor(spotTime * 0.5);
