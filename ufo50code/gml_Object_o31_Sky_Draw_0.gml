var xv = camera_get_view_x(view_get_camera(0));
draw_rectangle_color(xv + 48, 224, (xv + 384) - 48, 448, c_black, c_black, c_black, c_black, 0);

if (n > 0)
{
    for (var i = 0; i < n; i++)
        draw_sprite(s31_Sky, img[i], xv + xx[i], 224 + yy[i]);
}
