if (dFlash > 0)
{
    dFlash = 0;
    exit;
}

draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, -90 + (rotate * 90), c_white, 1);
