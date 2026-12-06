if (!init)
    exit;

if (dFlash > 0)
{
    if ((dFlash % 3) != 0)
        draw_sprite_ext(sprite_index, image_index, x + xOff, y, face, 1, 0, c_white, 1);
    
    dFlash--;
    exit;
}

draw_sprite_ext(sprite_index, image_index, x + xOff, y, face, 1, 0, c_white, 1);
