event_inherited();
var iimg = floor(tWarn / 5);

if (state == 2)
{
    if (yP < (camera_get_view_y(view_get_camera(0)) + 32))
        draw_sprite_ext(s08_Warn, iimg, xP, camera_get_view_y(view_get_camera(0)) + 64, 1, 1, 90, c_white, 1);
}
