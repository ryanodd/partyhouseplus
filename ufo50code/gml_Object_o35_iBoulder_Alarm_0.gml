if (instance_exists(oTextBox))
{
    alarm[0] = 30;
    exit;
}

with (o35_Game)
    scrSfx(soundEnvBoulderCrash, 70);

if (ox == o35_Game.pX && oy == o35_Game.pY)
{
    instance_destroy();
    instance_create(room_width * 0.5, room_height * 0.5, o35_iBoulderFall);
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_boulder_hit_crush");
}
else
{
    visible = true;
}
