if (cookFx)
    draw_sprite(sprite_index, 1, x + xOffset, y);
else
    draw_sprite(sprite_index, cooked, x, y);

if (bonusDraw)
{
    draw_sprite(s44_Resources, 1, x, y - 8);
    draw_text(x + 8, y - 8, bonusValue);
}
