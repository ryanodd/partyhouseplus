draw_sprite_part(sprite_index, image_index, scrollTime, 0, 384 - scrollTime, 64, x, y);
draw_sprite_part(sprite_index, image_index, 0, 0, scrollTime, 64, x + (384 - scrollTime), y);
draw_sprite_part(sprite_index, image_index, scrollTime * 2, 50, 384 - (scrollTime * 2), 14, x, y + 50);
draw_sprite_part(sprite_index, image_index, 0, 50, scrollTime * 2, 14, x + (384 - (scrollTime * 2)), y + 50);
