var onWall = instance_position(x + 16, y + 16, o20_Wall);

if (onWall)
    draw_sprite(sprite_index, image_index, x, y - 8);
else
    draw_sprite(sprite_index, image_index, x, y);
