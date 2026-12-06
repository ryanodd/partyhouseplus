duration--;
used = true;

if (rollDir == -1)
{
    rollDir = point_direction(o35_Game.pX, o35_Game.pY, ox, oy);
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_boulder_push");
}
else
{
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_boulder_push_fail");
}
