if (!init)
    exit;

for (var i = 0; i < image_xscale; i++)
{
    if (img[i] != -1)
        draw_sprite(s23_ATrain, img[i], x + (8 * i), y);
}
