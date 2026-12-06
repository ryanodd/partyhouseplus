if (instance_position(x + 16, y + 16, o20_Wall))
    onWall = true;
else
    onWall = false;

if (onWall)
    yShift = -12;
else
    yShift = -4;

scrFlicker(id, -1, 12, 6, x + moveX, y + yShift + moveY, 1, 1, 0);
