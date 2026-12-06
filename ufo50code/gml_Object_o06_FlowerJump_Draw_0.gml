draw_sprite(s06_Shadow, 0, x, y);
draw_sprite(sprite_index, -1, x, y - z);
z = max(z - 0.1, 0);
image_speed = max(image_speed - 0.1, 0.05);
