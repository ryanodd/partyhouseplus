if (state == 1)
{
    if (t > 0)
    {
        var xo;
        
        if ((t % 2) == 0)
            xo = 2;
        else
            xo = -2;
        
        scrSpriteColored(sprite_index, image_index, x + (t * xo), y, 1, 1, 16777215);
    }
    else
    {
        draw_self();
    }
}
