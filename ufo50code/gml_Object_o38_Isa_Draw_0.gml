if (state != 50)
{
    if (flash == false)
    {
        draw_sprite_ext(sprite_index, image_index, round(x), round(y), face, 1, 0, c_white, 1);
    }
    else
    {
        scrSpriteColored(sprite_index, image_index, x, y, face, 1, 16777215);
        flash = false;
    }
}
else if (t < 33)
{
    var sink = floor(t * 0.25);
    var xdoff;
    
    if (face == 1)
        xdoff = 0;
    else
        xdoff = 8;
    
    draw_sprite_part_ext(sprite_index, image_index, 0, 0, 8, 8 - sink, (x - 4) + xdoff, (y - 4) + sink, face, 1, c_white, 1);
}
