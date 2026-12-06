if (!init)
    exit;

if (!scrOnScreenEx(0))
    exit;

if ((dflash % 10) < 5)
    draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);

if (dflash > 0)
    dflash--;
