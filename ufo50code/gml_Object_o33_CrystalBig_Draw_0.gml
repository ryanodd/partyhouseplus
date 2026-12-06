if (hitTimer > 0)
    scrFlickerExt(sprite_index, image_index, 16777215, 6, 6, x, y, 1, 1, 0, 1);
else
    scrFlickerExt(sprite_index, image_index, 16777215, 120, 6, x, y, 1, 1, 0, 1);

if (instance_exists(o33_Game) && o33_Game.fogMargin > 0)
{
    if (!point_in_rectangle(round((bbox_left + bboxRight()) / 2), round((bbox_top + bboxBottom()) / 2), o33_Game.fogMargin, o33_Game.fogMargin, room_width - o33_Game.fogMargin - 1, room_height - o33_Game.fogMargin - 1))
        draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, global.palette[o33_Game.FOG_COLOR], o33_Game.FOG_ALPHA[o33_Game.fogAlpha]);
}
