if (!init)
    exit;

for (var i = 0; i < image_yscale; i++)
{
    if (i == 0)
        draw_sprite(sprite_index, 0 + img[i], x, y);
    else
        draw_sprite(sprite_index, 2 + img[i], x, y + (16 * i));
}
