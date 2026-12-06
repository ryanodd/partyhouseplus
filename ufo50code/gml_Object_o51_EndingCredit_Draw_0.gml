scrSetFont(global.fontTall);
scrSetFont(global.fontUFO);
draw_set_color(c_white);
drawAlpha += 0.005;
draw_set_alpha(drawAlpha);
draw_text_ce(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 80, scr51_String("ending_1"), 4);
draw_text_ce(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 96, scr51_String("ending_2"), 4);
draw_set_alpha(1);
