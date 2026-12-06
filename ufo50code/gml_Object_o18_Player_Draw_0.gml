if ((tBlink % 5) > 3)
    exit;

if (moveTimer > 0)
    draw_sprite(sprite_index, image_index, x, y);
else
    draw_sprite(sprite_index, 0, x, y);
