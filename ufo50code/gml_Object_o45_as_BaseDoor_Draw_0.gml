if (openCount == 0)
{
    if ((hitCount % 8) > 4)
        scrSpriteColored(sprite_index, image_index, x, y, 1, 1, global.palette[8]);
    else
        draw_self();
}
else
{
    var _openAmt = (openCount div 16) * 16;
    draw_sprite_part(sprite_index, image_index, 0, _openAmt, sprite_width, sprite_height - _openAmt, x, y);
}
