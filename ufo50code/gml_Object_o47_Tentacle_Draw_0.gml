if (state <= 2)
{
    for (var i = 2; i >= 0; i--)
        draw_sprite(sprite_index, 0, partx[i], party[i]);
    
    image_index = 2;
}
else
{
    for (var i = 2; i >= 0; i--)
        draw_sprite(sprite_index, 1, partx[i], party[i]);
    
    image_index = 3;
}

draw_self();
