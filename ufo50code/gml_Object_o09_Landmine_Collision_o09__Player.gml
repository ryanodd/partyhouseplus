if (activated == 0 && x > camera_get_view_x(view_get_camera(0)) && x < (camera_get_view_x(view_get_camera(0)) + 384) && scr09_CheckYAxis(y, other.y) && other.z == 0 && other.hp > 0)
    event_user(0);
