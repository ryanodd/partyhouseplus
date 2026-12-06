scrGetInput(0);

if (skippable)
{
    if (slowSkip)
    {
        if (fire2)
            skipCount += 1;
        else
            skipCount = 0;
        
        if (skipCount >= 80)
            instance_destroy();
    }
    else if (fire1pressed || fire2pressed)
    {
        instance_destroy();
    }
}

if (state == 0)
{
    scrollYdec += scrollSpeed;
    
    if (scrollYdec >= 1)
    {
        scrollY -= 1;
        scrollYdec = 0;
    }
    
    for (var i = 0; i < scrollMax; i++)
    {
        if (scrollStop)
        {
            if (scrollY <= scrollStopY)
            {
                state = 1;
                substate = 0;
                miscCount = 120;
            }
        }
        else if (scrollY < (-(fontHeight + 8) * scrollLines))
        {
            instance_destroy();
        }
    }
}
else if (state == 1)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else if (substate == 0)
    {
        fontColor = global.palette[8];
        substate++;
        miscCount = 60;
    }
    else if (substate == 1)
    {
        fontColor = global.palette[16];
        substate++;
        miscCount = 60;
    }
    else if (substate == 2)
    {
        fontColor = global.palette[29];
        substate++;
        miscCount = 60;
    }
    else if (substate == 3)
    {
        draw_set_colour(c_white);
        instance_destroy();
    }
}
