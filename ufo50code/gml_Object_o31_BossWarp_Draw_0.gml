if (state != 2)
    exit;

var spread = (61 - t) / 2;

if ((t % 4) < 2)
    scrSpriteColored(sprite_index, 0, x + spread, y, 1, 1, 16777215);
else
    scrSpriteColored(sprite_index, 0, x - spread, y, 1, 1, 16777215);
