if (global.g19_pearlCount > 0)
    draw_sprite(s19_Pearl, 0, xPearl[40], yPearl[40]);

if (dFlash)
    dFlash--;

if (!(dFlash > 0 && (dFlash % 5) > 3))
    draw_sprite_ext(sprite_index, image_index, x, y + yOffset, xface, 1, 0, c_white, 1);
