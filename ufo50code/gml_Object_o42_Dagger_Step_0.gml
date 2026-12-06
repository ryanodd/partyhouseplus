if (disableAll)
    exit;

event_inherited();

if (justDeflected)
{
    justDeflected = false;
    deltaX *= -0.5;
    deltaY = -4;
    harm = HARMLESS;
    exit;
}

if (touchLeft && deltaX < 0 && !bounced && !shortThrow)
{
    deltaX = 4;
    bounced = true;
    harm = HARM_ALL;
    ignoreWalls = true;
}
else if (touchRight && deltaX > 0 && !bounced && !shortThrow)
{
    deltaX = -4;
    bounced = true;
    harm = HARM_ALL;
    ignoreWalls = true;
}

if (instance_place(x, y, oJPlat___Wall) && bounced && !deflected)
{
    deflected = true;
    
    if (image_index == 0)
    {
        deltaX *= -0.5;
        deltaY = 0;
    }
    else
    {
        deltaX *= 0.5;
        deltaY *= -0.5;
    }
    
    harm = HARMLESS;
}

if (shortThrow)
{
    AIR_RESISTANCE = 0.1;
    
    if (touchLeft || touchRight)
        deltaX = 0;
    
    if (deltaX == 0)
        floatTimer++;
    
    if (floatTimer >= 8)
    {
        gravityOn = true;
        ignoreWalls = true;
        ignoreFloor = true;
        deflected = true;
        harm = HARMLESS;
    }
}

if (deflected)
{
    gravityOn = true;
    ignoreFloor = true;
    ignoreWalls = true;
}

if (y >= 216)
    instance_destroy();
