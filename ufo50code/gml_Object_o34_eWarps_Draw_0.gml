if (dFlash > 0)
{
    dFlash--;
}
else if ((x + xCenter) > camera_get_view_x(view_get_camera(0)) && (x + xCenter) < (camera_get_view_x(view_get_camera(0)) + 384))
{
    if (state == 1)
    {
        if ((t % 2) == 0)
            draw_sprite_ext(sprite_index, image_index, xPrev, yPrev, face, 1, 0, c_white, 1);
        else
            draw_sprite_ext(sprite_index, image_index, xx, yy, face, 1, 0, c_white, 1);
    }
    else if (state > 1)
    {
        draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
    }
}
