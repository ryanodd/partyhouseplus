if (!blinkToggle)
{
    scrSetFont(global.fontTall);
    scrDrawTextCenteredPoint(str, camera_get_view_x(view_get_camera(0)) + 192, yPos, 8);
    scrSetFont(global.fontDefault);
}
