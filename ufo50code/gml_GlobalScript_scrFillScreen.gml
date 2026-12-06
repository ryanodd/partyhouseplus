function scrFillScreen(arg0)
{
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    var oldColor = draw_get_color();
    draw_set_color(arg0);
    draw_rectangle(_xv, _yv, _xv + 384, _yv + 216, 0);
    draw_set_color(oldColor);
}
