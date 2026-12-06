if (state == 3 || state == 4)
{
    scrSetFont(global.fontTall);
    scrStringDrawCE(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 64, "stage_clear", 4);
    scrSetFont(global.fontDefault);
}
