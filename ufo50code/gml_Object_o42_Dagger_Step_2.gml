if (disableAll)
    exit;

if (deflected)
{
    image_index = 0;
    
    if ((timer % 3) == 0)
        imageAngle += 90;
}

if (!deflected)
{
    if (deltaX > 0)
        faceDirection = RIGHT;
    else if (deltaX < 0)
        faceDirection = LEFT;
}
