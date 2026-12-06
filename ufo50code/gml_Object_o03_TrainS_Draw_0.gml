for (i = 1; i < 4; i++)
{
    var wimg = img + 2;
    
    if ((i % 2) != 0)
    {
        if (wimg == 3)
            wimg = 2;
        else
            wimg = 3;
    }
    
    draw_sprite(sprite_index, wimg, x - (16 * i), y);
}

draw_self();
