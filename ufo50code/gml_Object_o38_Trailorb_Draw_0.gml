if (!active)
    exit;

if (damageValue == 0)
{
    if ((t % 3) == 0)
        draw_sprite(sprite_index, image_index + 3, x, y);
}
else
{
    draw_self();
}
