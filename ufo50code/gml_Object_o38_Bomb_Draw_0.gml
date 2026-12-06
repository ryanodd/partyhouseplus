if (dflash == 1)
{
    dflash = 0;
    exit;
}

draw_sprite_ext(sprite_index, image_index, round(x), round(y), 1, 1, rot, c_white, 1);
