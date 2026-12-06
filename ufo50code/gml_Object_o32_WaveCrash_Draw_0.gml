if (!scr32_OnScreen(0, x, y, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0))))
    exit;

draw_self();

if (wavetrail >= 0)
{
    var i = max(0, wavetrail - 7);
    
    while (i < (wavetrail + 1))
    {
        var _i = clamp(((image_index + wavetrail) - i) + 1, 0, 7);
        var _x = xstart + lengthdir_x(i * 16, direction);
        var _y = ystart + lengthdir_y(i * 16, direction);
        draw_sprite_ext(sprite_index, _i, _x, _y, 1, 1, direction, c_white, 1);
        i++;
    }
}
