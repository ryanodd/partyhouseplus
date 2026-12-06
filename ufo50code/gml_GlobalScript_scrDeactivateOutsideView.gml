function scrDeactivateOutsideView(arg0, arg1)
{
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    instance_deactivate_all(true);
    scrActivateRegion(_xv - arg0, _yv - arg1, 384 + (arg0 * 2), 216 + (arg1 * 2), true);
    instance_activate_object(obj_floor);
    thresh = 200;
    scrDeactivateRegion(_xv - arg0 - thresh, _yv - arg1 - thresh, 384 + ((arg0 + thresh) * 2), 216 + ((arg1 + thresh) * 2), false, true);
}
