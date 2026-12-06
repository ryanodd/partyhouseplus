var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
var _alpha = scrQuantize(alpha, 0.2);
draw_set_alpha(_alpha);
draw_rectangle_color(_xview, _yview, _xview + 384, _yview + 216, c_black, c_black, c_black, c_black, 0);
draw_set_alpha(1);
