var vertShift;

if (yFlip == 1)
    vertShift = 0;
else
    vertShift = 8;

if (!poisoned)
    scrFlicker(id, 16777215, 6, 6, x, y + vertShift, faceDirection, yFlip, 0);
else
    scrFlicker(id, global.palette[12], 6, 6, x, y + vertShift, faceDirection, yFlip, 0);
