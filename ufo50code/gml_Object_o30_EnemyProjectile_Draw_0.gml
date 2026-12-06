for (i = 3; i > 0; i--)
{
    var j = i * 2;
    draw_sprite(sprite_index, i, xt[j], yt[j]);
}

draw_self();
