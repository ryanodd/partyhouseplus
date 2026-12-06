if (active == 0)
    exit;

if (active == 3 && (t % 5) > 3)
    exit;

var _img = 0;

if (active > 1)
    _img = 1;

scr32_DrawWrapped(sprite_index, _img, x, y, 1, 1, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));
