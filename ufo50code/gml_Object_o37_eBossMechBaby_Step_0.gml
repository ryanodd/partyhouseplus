event_inherited();

if (instance_exists(oTextBox))
{
    speed = 0;
    exit;
}

if (invincibility > 0)
{
    if (speed > 0)
        speed -= 0.2;
    
    state = 0;
    moveCount = 20;
}
else if (instance_exists(o37_eBossMech))
{
    x = o37_eBossMech.x + (cos(angle) * dist);
    y = o37_eBossMech.y + (sin(angle) * dist);
    angle += 0.017453292519943295;
    
    if (extend)
    {
        if (dist < 64)
            dist += 0.5;
        else
            extend = false;
    }
    else if (dist > 16)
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
