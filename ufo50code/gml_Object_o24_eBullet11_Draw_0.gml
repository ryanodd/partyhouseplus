for (var i = 2; i > 0; i--)
{
    var ii = i * 5;
    draw_sprite(sprite_index, i, floor(xt[ii]), floor(yt[ii]));
}

draw_sprite(sprite_index, image_index, floor(x), floor(y));
