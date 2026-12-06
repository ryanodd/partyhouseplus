var onWall = instance_position(x + 16, y + 16, o20_Wall);

if (onWall)
    yShift = -8;
else
    yShift = 0;

scrFlicker(id, -1, 12, 6, x, y + yShift, 1, 1, 0);
