if ((camera_get_view_x(view_get_camera(0)) + 384) < round(x + ((image_xscale - 6) * 16) + ((camera_get_view_x(view_get_camera(0)) * 0.5) % 64)))
{
    for (var i = x; i < (x + ((image_xscale - 6) * 16)); i += 64)
        draw_sprite(s45_BGParallaxMount, 0, round(x + i + ((camera_get_view_x(view_get_camera(0)) * 0.5) % 64)), y - 1);
}
