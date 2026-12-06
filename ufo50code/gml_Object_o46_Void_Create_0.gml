depth = 200;
xOff[0] = 0;
xOff[1] = 0;
xOff[2] = 0;
instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 16, oBlockFull);
instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 176, oBlockFull);

if (room != rm46_PhotoShoot07)
    instance_create(x, y, o46_LevelEnd);
