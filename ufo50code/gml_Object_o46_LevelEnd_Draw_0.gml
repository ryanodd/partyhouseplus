var x1 = camera_get_view_x(view_get_camera(0));
var x2 = camera_get_view_x(view_get_camera(0)) + 384;
var y1 = camera_get_view_y(view_get_camera(0));
var y2 = camera_get_view_y(view_get_camera(0)) + 224;
draw_rectangle_color(x1, y1, x2, (y1 + siz) - 1, cb, cb, cb, cb, 0);
draw_rectangle_color(x1, y2, x2, y2 - siz - 1, cb, cb, cb, cb, 0);

if (state == 11)
    draw_text(camera_get_view_x(view_get_camera(0)) + 32, camera_get_view_y(view_get_camera(0)) + 32, "CREDITS HERE");
