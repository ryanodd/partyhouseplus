if (!gripWall)
{
    if (faceDirection == RIGHT)
    {
        if (!poisoned)
            scrFlicker(id, 16777215, 6, 6, x, y, faceDirection, 1, 90);
        else
            scrFlicker(id, global.palette[12], 6, 6, x, y, faceDirection, 1, 90);
    }
    else if (!poisoned)
    {
        scrFlicker(id, 16777215, 6, 6, x, y, faceDirection, 1, -90);
    }
    else
    {
        scrFlicker(id, global.palette[12], 6, 6, x, y, faceDirection, 1, -90);
    }
}
else
{
    event_inherited();
}
