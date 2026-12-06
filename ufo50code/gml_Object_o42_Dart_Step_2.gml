if (disableAll)
    exit;

if (deflected)
{
    if ((timer % 4) == 0)
        imageAngle += 90;
}

if (!deflected)
{
    if (aimerAngle >= -90 && aimerAngle < -67.5)
    {
        faceDirection = 1;
        image_index = 0;
        imageAngle = 270;
    }
    else if (aimerAngle >= -67.5 && aimerAngle < -22.5)
    {
        faceDirection = 1;
        image_index = 1;
        imageAngle = -90;
    }
    else if (aimerAngle >= -22.5 && aimerAngle < 22.5)
    {
        faceDirection = 1;
        image_index = 0;
    }
    else if (aimerAngle >= 22.5 && aimerAngle < 67.5)
    {
        faceDirection = 1;
        image_index = 1;
        imageAngle = 0;
    }
    else if (aimerAngle >= 67.5 && aimerAngle < 112.5)
    {
        faceDirection = 1;
        image_index = 0;
        imageAngle = 90;
    }
    else if (aimerAngle >= 112.5 && aimerAngle < 157.5)
    {
        faceDirection = -1;
        image_index = 1;
        imageAngle = 0;
    }
    else if (aimerAngle >= 157.5 && aimerAngle < 202.5)
    {
        faceDirection = -1;
        image_index = 0;
    }
    else if (aimerAngle >= 202.5 && aimerAngle < 247.5)
    {
        faceDirection = -1;
        image_index = 1;
        imageAngle = 90;
    }
    else if (aimerAngle >= 247.5 && aimerAngle <= 270)
    {
        faceDirection = 1;
        image_index = 0;
        imageAngle = 270;
    }
}

if (sticky && timer >= 6)
{
    if ((timer % 6) == 0)
    {
        var fx = scr42_FX(s42_SmokePuff, 0.25, x - (3 * deltaX), y - (3 * deltaY));
        
        with (fx)
            depth = 56;
    }
}
