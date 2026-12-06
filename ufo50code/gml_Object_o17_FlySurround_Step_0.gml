event_inherited();

if (instance_exists(o17_BigFly))
{
    x = o17_BigFly.x + (cos(angle) * dist);
    y = o17_BigFly.y + (sin(angle) * dist);
    angle += 0.017453292519943295;
    
    if (extend)
    {
        if (dist < 32)
            dist += 0.5;
        else
            extend = false;
    }
    else if (dist > 14)
    {
        dist -= 0.5;
    }
    else
    {
        extend = true;
    }
}
else
{
    instance_destroy();
}
