if (state == 10)
{
    draw_sprite_ext(sprite_index, image_index, x, y - 16, 1, 1, 0, c_white, 1);
    exit;
}

if (state == 20)
{
    draw_sprite_ext(sprite_index, image_index, x, y + 16, 1, -1, 0, c_white, 1);
    exit;
}

draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, rot, c_white, 1);
