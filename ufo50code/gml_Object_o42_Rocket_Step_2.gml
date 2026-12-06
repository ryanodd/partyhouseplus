if (disableAll)
    exit;

if (deflected)
{
    if ((timer % 4) == 0)
        imageAngle += 90;
}

if (deltaX > 0)
    faceDirection = RIGHT;
else
    faceDirection = LEFT;

if (!deflected && timer >= 12 && armed)
{
    if ((timer % 6) == 0)
    {
        var fx = scr42_FX(s42_SmokePuff, 0.25, x - (3 * deltaX), y - (3 * deltaY));
        
        with (fx)
            depth = 56;
    }
}
