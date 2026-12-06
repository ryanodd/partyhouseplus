if (!instance_exists(o29_Game))
    exit;

if (scrOnScreenEx(0))
    beenOnScreen = true;

if (beenOnScreen && x <= (camera_get_view_x(view_get_camera(0)) - 16) && !o29_Game.checkPointScroll)
    instance_destroy();
