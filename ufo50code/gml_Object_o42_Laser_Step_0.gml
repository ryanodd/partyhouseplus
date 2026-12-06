if (disableAll)
    exit;

event_inherited();

if (justDeflected)
{
    instance_destroy();
    exit;
}

if (instance_place(x, y, o42_Floor) && !bounced)
{
    aY = floor(aY / 8) * 8;
    y = aY;
    aX += 8;
    x = round(aX);
    deltaY *= -1;
    bounced = true;
}
else if (instance_place(x, y, o42_Ceiling) && !bounced)
{
    aY = ceil(aY / 8) * 8;
    y = aY;
    aX += 8;
    x = round(aX);
    deltaY *= -1;
    bounced = true;
}
else if (instance_place(x, y, oJPlat___Wall) && !bounced)
{
    if (deltaX < 0)
        aX = ceil(aX / 8) * 8;
    else
        aX = floor(aX / 8) * 8;
    
    x = aX;
    
    if (deltaY < 0)
        aY -= 8;
    else
        aY += 8;
    
    y = round(aY);
    deltaX *= -1;
    bounced = true;
}
else if (instance_place(x, y, o42_Floor) && bounced)
{
    scrFX(s42_ShotFxA, 0.1, x, y);
    instance_destroy();
    exit;
}
else if (instance_place(x, y, o42_Ceiling) && bounced)
{
    scrFX(s42_ShotFxA, 0.1, x, y);
    instance_destroy();
    exit;
}
else if (instance_place(x, y, oJPlat___Wall) && bounced)
{
    scrFX(s42_ShotFxA, 0.1, x, y);
    instance_destroy();
    exit;
}

if (bounced && timer > 8)
    harm = HARM_ALL;
