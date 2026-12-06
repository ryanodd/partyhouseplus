var _x = camera_get_view_x(view_get_camera(0)) + 48;
draw_sprite_part(bg31_ElfazarTrain, 0, 0, 0, 288, 32, _x, 0);
draw_sprite_part(bg31_ElfazarTrain, 0, 0, 32, 288, 16, round(_x + xBG), 32);
draw_sprite_part(bg31_ElfazarTrain, 0, 0, 32, 288, 16, round(_x + xBG + 288), 32);
draw_sprite_part(bg31_ElfazarTrain, 0, 0, 48, 288, 32, round(_x + xBG2), 48);
draw_sprite_part(bg31_ElfazarTrain, 0, 0, 48, 288, 32, round(_x + xBG2 + 288), 48);
