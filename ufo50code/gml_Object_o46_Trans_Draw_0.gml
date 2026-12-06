var x1 = camera_get_view_x(view_get_camera(0));
var x2 = x1 + 384;
var y1 = camera_get_view_y(view_get_camera(0));
var y2 = y1 + 224;
draw_rectangle_color(x1, y1, x2, (y1 + siz) - 1, c_black, c_black, c_black, c_black, 0);
draw_rectangle_color(x1, y2, x2, y2 - siz - 1, c_black, c_black, c_black, c_black, 0);
