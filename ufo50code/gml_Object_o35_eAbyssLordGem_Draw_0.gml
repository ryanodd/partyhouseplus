if (state == 4 && (generalTimer % 6) < 3)
    exit;

if (inForeground && (generalTimer % 20) < 2)
    scrSpriteColored(sprite_index, gemIndex, x, y, 1, 1, 16777215);
else
    draw_sprite(sprite_index, gemIndex, x, y);
