if (disableAll)
    exit;

event_inherited();

if (stickTimer)
    stickTimer--;

if (!deflected && !stickTimer)
{
    if (bboxBottom() >= o42_Game.BOTTOM_BOUNDARY || bbox_top < o42_Game.TOP_BOUNDARY)
    {
        deflected = true;
        deltaX *= 0.5;
        deltaY *= -0.5;
        imageAngle = 0;
    }
    else if (bbox_left < o42_Game.LEFT_BOUNDARY || bboxRight() >= o42_Game.RIGHT_BOUNDARY)
    {
        if (sticky)
        {
            if (deltaX > 0)
            {
                x = o42_Game.RIGHT_BOUNDARY - 4;
                aX = x;
            }
            else
            {
                x = o42_Game.LEFT_BOUNDARY + 4;
                aX = x;
            }
            
            deltaX = 0;
            deltaY = 0;
            sticky = false;
            stickTimer = 96;
            harm = HARMLESS;
            depth = 200;
        }
        else
        {
            deflected = true;
            deltaX *= -0.5;
            deltaY = 0;
            imageAngle = 0;
            depth = 25;
        }
    }
}

if (justDeflected)
{
    justDeflected = false;
    deltaX *= -0.5;
    deltaY = -4;
    imageAngle = 0;
}

if (deflected)
{
    gravityOn = true;
    harm = HARMLESS;
}

if (y >= 216)
{
    instance_destroy();
    exit;
}
