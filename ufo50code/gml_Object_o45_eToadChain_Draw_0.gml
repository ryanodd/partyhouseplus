if (x > (camera_get_view_x(view_get_camera(0)) + 16))
{
    gpu_set_fog(true, c_black, 0, 0);
    draw_sprite(sprite_index, 0, x, y);
    gpu_set_fog(false, c_black, 0, 0);
    draw_sprite(sprite_index, 0, x, y - 24);
}

if (image_xscale == 1)
{
    tx = x + (8 * (x > (camera_get_view_x(view_get_camera(0)) + 16)));
    
    while (tx < xstart)
    {
        gpu_set_fog(true, c_black, 0, 0);
        draw_sprite(sprite_index, 1, tx, y);
        gpu_set_fog(false, c_black, 0, 0);
        draw_sprite(sprite_index, 1, tx, y - 24);
        tx += 16;
    }
}
else
{
    tx = x - 8;
    
    while (tx > xstart)
    {
        gpu_set_fog(true, c_black, 0, 0);
        draw_sprite(sprite_index, 1, tx, y);
        gpu_set_fog(false, c_black, 0, 0);
        draw_sprite(sprite_index, 1, tx, y - 24);
        tx -= 16;
    }
}
