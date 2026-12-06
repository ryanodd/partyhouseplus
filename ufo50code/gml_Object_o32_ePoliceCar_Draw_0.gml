sprite_index = s32_PoliceCar;
var xp = x;
var yp = y;
draw_sprite(sprite_index, image_index, x, y - zHeight);
draw_sprite(sprite_index, image_index, xp - room_width, yp - zHeight);
draw_sprite(sprite_index, image_index, xp + room_width, yp - zHeight);
draw_sprite(sprite_index, image_index, xp, yp - room_height - zHeight);
draw_sprite(sprite_index, image_index, xp, (yp + room_height) - zHeight);
