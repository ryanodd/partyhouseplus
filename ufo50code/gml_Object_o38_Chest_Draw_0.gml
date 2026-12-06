if (!dflash)
{
    draw_self();
}
else
{
    dflash = false;
    scrSpriteColored(sprite_index, image_index, x, y, 1, 1, 16777215);
}

if (state == 1)
{
    for (var i = 0; i < 3; i++)
        draw_sprite(sFX_WhiteBall, 2 + global.halfTime, xs[i], ys[i]);
}
