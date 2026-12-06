for (var i = 0; i < image_xscale; i++)
{
    var xi = i * 16;
    
    if (!flip)
        draw_sprite(sprite_index, image_index, x + xi, y);
    else
        draw_sprite_ext(sprite_index, image_index, x + xi, y + 16, 1, -1, 0, c_white, 1);
}
