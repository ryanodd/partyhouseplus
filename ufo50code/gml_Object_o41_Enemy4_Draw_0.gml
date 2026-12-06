if (!climbing)
{
    if (!poisoned)
        scrFlicker(id, 16777215, 6, 6, x, y, faceDirection, 1, 0);
    else
        scrFlicker(id, global.palette[12], 6, 6, x, y, faceDirection, 1, 0);
}
else if (faceDirection == LEFT)
{
    if (!poisoned)
        scrFlicker(id, 16777215, 6, 6, x, y, faceDirection, 1, -90);
    else
        scrFlicker(id, global.palette[12], 6, 6, x, y, faceDirection, 1, -90);
}
else if (!poisoned)
{
    scrFlicker(id, 16777215, 6, 6, x, y, faceDirection, 1, 90);
}
else
{
    scrFlicker(id, global.palette[12], 6, 6, x, y, faceDirection, 1, 90);
}
