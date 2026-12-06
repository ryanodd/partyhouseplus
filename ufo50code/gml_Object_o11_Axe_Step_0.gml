if (state == 0)
{
    xx += (face * xsp);
    ysp += 0.05;
    yy += ysp;
    ysp = min(ysp, 2.5);
    
    if (ysp < -0.75)
        image_index = 0;
    else if (ysp < 0.75)
        image_index = 1;
    else
        image_index = 2;
    
    if (face == 1)
    {
        x = floor(xx);
        y = floor(yy);
    }
    else
    {
        x = ceil(xx);
        y = ceil(yy);
    }
    
    if (!scrOnScreenEx(0))
        instance_destroy();
    
    if (place_meeting(x, y, oBlockPar))
    {
        x = -100;
        state++;
    }
}
else if (state == 1)
{
    if (t++ >= 40)
        instance_destroy();
}
