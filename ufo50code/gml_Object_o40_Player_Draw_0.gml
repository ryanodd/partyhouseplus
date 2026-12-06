if (state != 4 && state != 8 && state != 98)
    draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
else
    draw_self();

if (state == 50)
    draw_text(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)) + 16, "GOD MODE");
