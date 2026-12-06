if (deathTimer <= 16)
{
    if (myColor == RED)
        gpu_set_fog(true, global.palette[23], 0, 0);
    else
        gpu_set_fog(true, global.palette[21], 0, 0);
    
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, 1);
    
    if (myColor == RED)
        gpu_set_fog(false, global.palette[23], 0, 0);
    else
        gpu_set_fog(false, global.palette[21], 0, 0);
    
    if (myColor == RED)
        draw_set_color(global.palette[21]);
    else
        draw_set_color(global.palette[23]);
    
    for (var i = bbox_left; i <= bboxRight(); i++)
    {
        for (var j = bbox_top; j <= bboxBottom(); j++)
        {
            if (((i + j) / 2) == floor((i + j) / 2))
                draw_point(i, j);
        }
    }
}
else
{
    if (myColor == RED)
        gpu_set_fog(true, global.palette[23], 0, 0);
    else
        gpu_set_fog(true, global.palette[21], 0, 0);
    
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, 1);
    
    if (myColor == RED)
        gpu_set_fog(false, global.palette[23], 0, 0);
    else
        gpu_set_fog(false, global.palette[21], 0, 0);
}
