if (x > (camera_get_view_x(view_get_camera(0)) + 384) || x < (camera_get_view_x(view_get_camera(0)) - 32))
    exit;

if (bgCount != 0)
{
    for (var i = 0; i < bgCount; i++)
    {
        if (iBg[i] == 0)
            draw_sprite_part(sprite_index, img + 1, 0, 0, 16, 16, xBg[i], yBg[i]);
        else if (iBg[i] == 1)
            draw_sprite_part(sprite_index, img + 1, 0, 16, 16, 16, xBg[i], yBg[i]);
        else if (iBg[i] == 2)
            draw_sprite_part(sprite_index, img + 1, 16, 0, 16, 16, xBg[i], yBg[i]);
        else if (iBg[i] == 3)
            draw_sprite_part(sprite_index, img + 1, 0, 8, 16, 8, xBg[i], yBg[i] + 8);
        else
            draw_sprite_part(sprite_index, img + 1, 16, 8, 16, 8, xBg[i], yBg[i] + 8);
    }
}

draw_self();
