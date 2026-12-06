if (dFlash > 0)
    dFlash--;
else if ((x + xCenter) > camera_get_view_x(view_get_camera(0)) && (x + xCenter) < (camera_get_view_x(view_get_camera(0)) + 384))
    draw_sprite_ext(sprite_index, image_index, x, y, face, yFace, 0, c_white, 1);
