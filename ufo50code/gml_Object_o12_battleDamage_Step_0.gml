if (delay > 0)
{
    delay -= 1;
    
    if (delay == 0)
    {
        if (createPow)
        {
            instance_create(x, y, o12_BattleFXPow);
            createPow = false;
        }
        
        vspeed = -4;
        alarm[0] = 60;
    }
}
else
{
    visible = true;
    
    if (y > (origY + 8))
    {
        y = origY + 8;
        vspeed = 0;
    }
    else if (vspeed < 4)
    {
        vspeed += 0.25;
    }
}
