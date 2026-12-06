draw_self();

if (player == 0 && timer < 4)
{
    scrSetFont(global.fontTall);
    scrDrawTextCentered(string(timer) + "...", camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 108) - 8, 8, 384);
    scrSetFont(global.fontDefault);
}
