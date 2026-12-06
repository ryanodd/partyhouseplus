var tx = camera_get_view_x(view_get_camera(0)) + 192;
var ty = camera_get_view_y(view_get_camera(0)) + 108;
scrDrawMenuBorderCentered(64, 256, 80);

if (strLower == "")
    scrDrawTextCentered(string_even(strUpper, 1), tx - 100, ty - 16, 8, 200);
else
    scrDrawTextCentered(string_even(strUpper, 1), tx - 100, ty - 32, 8, 200);

scrDrawTextCentered(string_even(strLower, 1), tx - 100, ty - 8, 8, 200);

if (sel == 0)
    draw_set_color(global.palette[3]);
else
    draw_set_color(global.palette[0]);

draw_text(tx - 64, ty + 16, scrStringManual("option_yes", 0));

if (sel == 1)
    draw_set_color(global.palette[3]);
else
    draw_set_color(global.palette[0]);

draw_text(tx + 40, ty + 16, scrStringManual("option_no", 0));
