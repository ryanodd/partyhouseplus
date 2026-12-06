function set_view(arg0, arg1)
{
    camera_set_view_pos(view_get_camera(0), arg0, arg1);
}

function set_xview(arg0)
{
    var _cam = view_get_camera(0);
    camera_set_view_pos(_cam, arg0, camera_get_view_y(_cam));
}

function set_yview(arg0)
{
    var _cam = view_get_camera(0);
    camera_set_view_pos(_cam, camera_get_view_x(_cam), arg0);
}
