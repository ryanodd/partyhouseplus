if (o45__Game.currLevel != 2)
    exit;

draw_sprite_part(bg45_Asimovator, 0, 0, 0, 384, 224, camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + elevator_BG_pos) - 216);
draw_sprite_part(bg45_Asimovator, 0, 0, 0, 384, 224, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + elevator_BG_pos);
draw_set_color(c_black);
draw_rectangle(camera_get_view_x(view_get_camera(0)) + 64, ((camera_get_view_y(view_get_camera(0)) + 216) - 40) + (elevator_BG_pos % 16), (camera_get_view_x(view_get_camera(0)) + 384) - 80, camera_get_view_y(view_get_camera(0)) + 216, 0);
draw_set_color(c_white);
