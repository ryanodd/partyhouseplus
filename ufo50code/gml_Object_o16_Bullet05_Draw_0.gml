if (blink > 0)
{
    blink--;
    exit;
}

draw_sprite_ext(sprite_index, image_index, x, y, xdir, ydir, 0, c_white, 1);
