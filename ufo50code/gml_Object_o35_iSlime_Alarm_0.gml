if (instance_exists(oTextBox))
{
    alarm[0] = 10;
    exit;
}

if (ox == o35_Game.pX && oy == o35_Game.pY)
{
    instance_destroy();
    instance_create(room_width * 0.5, -room_height * 0.75, o35_iSlimeFall);
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_slime_hit_blind");
    scr35_UpdateVision();
}
else
{
    instance_destroy();
    o35_Game.map[ox][oy] = "6";
    scr35_UpdateVision();
}
