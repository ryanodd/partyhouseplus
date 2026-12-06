if (asymmetrical)
{
    if (!poisoned)
        scrFlicker(id, 16777215, 6, 6, x, y, faceDirection, yFlip, 0);
    else
        scrFlicker(id, global.palette[12], 6, 6, x, y, faceDirection, yFlip, 0);
}
else if (!poisoned)
{
    scrFlicker(id, 16777215, 6, 6, x, y, 1, yFlip, 0);
}
else
{
    scrFlicker(id, global.palette[12], 6, 6, x, y, 1, yFlip, 0);
}
