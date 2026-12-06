if (!dflash)
    draw_sprite_ext(s38_eeRandarBottom, (legs * 3) + iLegs, x, y + 12, face, 1, 0, c_white, 1);
else
    scrSpriteColored(s38_eeRandarBottom, (legs * 3) + iLegs, x, y + 12, face, 1, 16777215);

event_inherited();
