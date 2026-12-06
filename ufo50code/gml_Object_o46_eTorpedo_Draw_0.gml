if (state == 0)
    draw_sprite(s46_Warn, tImg, camera_get_view_x(view_get_camera(0)), y - 8);
else if (state > 0)
    event_inherited();
