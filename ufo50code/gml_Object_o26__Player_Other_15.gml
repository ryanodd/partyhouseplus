if (type == CHAR_BOY)
    x = camera_get_view_x(view_get_camera(0)) + 32;
else
    x = camera_get_view_x(view_get_camera(0)) + 352;

y = camera_get_view_y(view_get_camera(0)) + 192;
invincibility = 160;
sprite_index = sprStand;
image_index = 0;
image_speed = 0;
visible = true;
dead = false;
event_user(6);
