if ((x + 8) > camera_get_view_x(view_get_camera(0)) && (x + 8) < (camera_get_view_x(view_get_camera(0)) + 384) && (y + 24) > camera_get_view_y(view_get_camera(0)) && (y + 24) < (camera_get_view_y(view_get_camera(0)) + 216))
{
    var obj = instance_create(x, y + 32, o45_eFire);
    obj.direction = 270;
}

alarm[0] = 150;
