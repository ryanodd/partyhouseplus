if ((damaged % 3) != 1)
{
    if (!wet || state == 9)
        draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
    else
        draw_sprite_part_ext(sprite_index, image_index, 0, 0, 16, sprite_get_height(sprite_index) - 8, x - sprite_get_xoffset(sprite_index) - (min(face, 0) * 16), y - sprite_get_yoffset(sprite_index), face, 1, c_white, 1);
}
