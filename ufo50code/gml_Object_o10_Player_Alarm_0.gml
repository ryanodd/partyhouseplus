if (visible && hurt == 0 && y > 64)
{
    instance_create(x, y, o10_fxBubbleSmall);
    
    if (xVel > 0 || yVel > 0)
        alarm[0] = 40;
    else
        alarm[0] = 80;
}
else
{
    alarm[0] = 40;
}
