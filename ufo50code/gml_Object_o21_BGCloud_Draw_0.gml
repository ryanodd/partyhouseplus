if (foreground)
{
    if (color)
    {
        gpu_set_fog(true, global.palette[color], 0, 0);
        draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, c_white, 0.5);
        gpu_set_fog(false, global.palette[color], 0, 0);
    }
    else
    {
        gpu_set_fog(true, c_white, 0, 0);
        draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, c_white, 0.5);
        gpu_set_fog(false, c_white, 0, 0);
    }
}
else if (color)
{
    scrSpriteColored(sprite_index, image_index, x, y, 1, 1, global.palette[color]);
}
else
{
    draw_self();
}
