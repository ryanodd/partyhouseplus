if (onWall)
    yShift = -12;
else
    yShift = -4;

if (!lethal)
    isFlickering = true;

scrFlicker(id, -1, 12, 6, x, y + yShift, 1, 1, 0);
