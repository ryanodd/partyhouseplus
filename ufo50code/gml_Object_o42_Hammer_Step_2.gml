if (disableAll)
    exit;

var rotDir = -faceDirection;

if (!deflected)
{
    if (abs(deltaY) < 0.5)
        imageAngle = rotDir * 90;
    else if (deltaY >= 0.5)
        imageAngle = rotDir * 180;
    else if (deltaY >= 2.5)
        imageAngle = rotDir * 270;
}
else if ((timer % 4) == 0)
{
    imageAngle += (rotDir * 90);
}

if (deltaX > 0)
    faceDirection = RIGHT;
else
    faceDirection = LEFT;
