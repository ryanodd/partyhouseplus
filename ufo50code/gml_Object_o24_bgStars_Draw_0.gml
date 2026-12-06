var _xview = camera_get_view_x(view_get_camera(0));

for (var i = 0; i < 16; i++)
{
    var xd = _xview + (16 * xx[i]);
    
    if (xd > x)
        draw_sprite(s24_bgStars, ii[i], xd, y + (16 * yy[i]));
}
