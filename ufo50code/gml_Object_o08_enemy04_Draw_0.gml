event_inherited();
var iimg = floor(tWarn / 5);

if (direction == 180)
{
    if (xP > (camera_get_view_x(view_get_camera(0)) + 384 + 16))
        draw_sprite(s08_Warn, iimg, camera_get_view_x(view_get_camera(0)) + 368, yP);
}
else if (direction == 0)
{
    if (xP < (camera_get_view_x(view_get_camera(0)) - 16))
        draw_sprite_ext(s08_Warn, iimg, camera_get_view_x(view_get_camera(0)) + 16, yP, 1, 1, 180, c_white, 1);
}
else if (direction == 90)
{
    if (yP > (camera_get_view_y(view_get_camera(0)) + 216 + 16))
        draw_sprite_ext(s08_Warn, iimg, xP, camera_get_view_y(view_get_camera(0)) + 200, 1, 1, 270, c_white, 1);
}
else if (direction == 270)
{
    if (yP < (camera_get_view_y(view_get_camera(0)) + 32))
        draw_sprite_ext(s08_Warn, iimg, xP, camera_get_view_y(view_get_camera(0)) + 64, 1, 1, 90, c_white, 1);
}
