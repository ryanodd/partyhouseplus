if (!verify(o13_Game))
    exit;

x -= o13_Game.trainSpeed;

if (x < (camera_get_view_x(view_get_camera(0)) - 192))
    instance_destroy();
