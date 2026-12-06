scrSpriteColored(sprite_index, image_index, x, y + 2, image_xscale, image_yscale, 0);

if (hitTimer > 0)
{
    if (!hurtFlag)
        scrFlicker(id, global.palette[15], 6, 6, x, y, 1, 1, 0);
    else
        scrFlicker(id, global.palette[2], 6, 6, x, y, 1, 1, 0);
}
else
{
    scrFlicker(id, 16777215, 120, 6, x, y, 1, 1, 0);
}

if (instance_exists(o33_Game) && o33_Game.fogMargin > 0)
{
    if (!point_in_rectangle(pX, pY, o33_Game.fogMargin, o33_Game.fogMargin, room_width - o33_Game.fogMargin - 1, room_height - o33_Game.fogMargin - 1))
        draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, global.palette[o33_Game.FOG_COLOR], o33_Game.FOG_ALPHA[o33_Game.fogAlpha]);
}
