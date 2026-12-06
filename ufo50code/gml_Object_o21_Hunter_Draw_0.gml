draw_self();

if (image_speed > 0)
{
    if (image_index < 2)
        draw_sprite(s21_HunterConfused, 0, x, y - 8);
    else
        draw_sprite(s21_HunterConfused, 1, x, y - 8);
}
