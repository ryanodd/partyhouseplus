var onWall = instance_position(x + 16, y + 16, o20_Wall);

if (onWall)
    yShift = -8;
else
    yShift = 0;

draw_sprite(sprite_index, image_index, x, y + yShift);
