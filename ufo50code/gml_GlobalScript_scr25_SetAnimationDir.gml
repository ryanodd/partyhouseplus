function scr25_SetAnimationDir()
{
    if (direction > 20 && direction < 70)
    {
        faceLeft = false;
        direction = 45;
        dir = 1;
    }
    else if (direction > 110 && direction < 160)
    {
        faceLeft = true;
        direction = 135;
        dir = 1;
    }
    else if (direction > 200 && direction < 250)
    {
        faceLeft = true;
        direction = 225;
        dir = 3;
    }
    else if (direction > 290 && direction < 340)
    {
        faceLeft = false;
        direction = 315;
        dir = 3;
    }
    else if (direction >= 70 && direction <= 110)
    {
        faceLeft = false;
        direction = 90;
        dir = 0;
    }
    else if (direction >= 160 && direction <= 200)
    {
        faceLeft = true;
        direction = 180;
        dir = 2;
    }
    else if (direction >= 250 && direction <= 290)
    {
        faceLeft = false;
        direction = 270;
        dir = 4;
    }
    else
    {
        faceLeft = false;
        direction = 0;
        dir = 2;
    }
}
