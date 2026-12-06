var tx = camera_get_view_x(view_get_camera(0)) + 192;
var ty = camera_get_view_y(view_get_camera(0)) + 108;
scrDrawMenuBorderCentered(64, 256, 64);
var displayText = string_line_breaks(str, 24, 2);
draw_text_centered(tx, ty - 32, string_even(displayText[0], 1), 8);
draw_text_centered(tx, ty - 16, string_even(displayText[1], 1), 8);
draw_set_color(global.palette[3]);
draw_text(tx - 8, ty, scrStringManual("option_ok", 0));
