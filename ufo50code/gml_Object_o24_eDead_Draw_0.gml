if (type == 1)
{
    if (flash == 10)
    {
        scrSpriteColored(sprite_index, image_index, x, y, -dir, 1, 16777215);
        flash = 0;
    }
    else if (flash > 0)
    {
        draw_sprite(sWCircle, 4, x, y);
        flash--;
    }
    else if (state == 0)
    {
        draw_sprite_ext(sprite_index, image_index, x, y, -dir, 1, 0, c_white, 1);
    }
}
else if (type == 2)
{
    for (var i = 0; i < node; i++)
    {
        var ni = 0;
        
        if (i < 2)
            ni = 1;
        
        draw_sprite(sNode[i], ni, xNode[i], yNode[i]);
    }
    
    if (flash > 0)
    {
        draw_sprite(sWCircle, 0, x, y);
        flash--;
    }
}
else if (type == 3)
{
    draw_sprite_ext(sprite_index, image_index, floor(x), floor(y), face, 1, 0, c_white, 1);
}
else if (type == 4)
{
    if (state == 0)
        draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, rot, c_white, 1);
    else if (state == 1 && t == 0)
        draw_sprite(sWCircle, 0, x, y);
}
else if (type == 5)
{
    draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
}
else if (type == 6)
{
    if (t < 60 || (t % 8) < 4)
        draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
}
else if (type == 7)
{
    draw_self();
}
