event_inherited();

if (deltaX == 0 && deltaY == 0)
{
    image_speed = 0;
    image_index = 0;
    spinning = false;
    imageAngle = round(image_angle / 180) * 180;
    KNOCKDOWN_OBJECT = false;
}
else
{
    image_speed = 0.3;
    
    if (justCollided)
        spinning = true;
    
    KNOCKDOWN_OBJECT = true;
}

if (x <= 16 || x >= 368 || y <= 48 || y >= 208)
{
    if ((deltaX + deltaY) == 0)
        instance_destroy();
}

if (t++ >= 1200)
    instance_destroy();
