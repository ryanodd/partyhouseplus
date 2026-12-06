function scrDeactivateOutsideViewEx(arg0, arg1, arg2)
{
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    scrDeactivateRegion(_xv - arg0, _yv - arg1, 384 + (arg0 * 2), 216 + (arg1 * 2), false, true);
    scrActivateRegion(_xv - arg0, _yv - arg1, 384 + (arg0 * 2), 216 + (arg1 * 2), true);
    instance_activate_object(obj_floor);
    scrDeactivateRegion(_xv - arg0 - arg2, _yv - arg1 - arg2, 384 + ((arg0 + arg2) * 2), 216 + ((arg1 + arg2) * 2), false, true);
}
