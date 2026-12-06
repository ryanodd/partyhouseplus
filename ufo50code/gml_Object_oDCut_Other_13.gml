scrGetInput(0);

if (fire1pressed || fire2pressed)
{
    if (skippable)
        instance_destroy();
}

if (state == 0)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else if (substate == 0)
    {
        fontColor = global.palette[29];
        substate++;
        miscCount = textFadeSpeed;
    }
    else if (substate == 1)
    {
        fontColor = global.palette[16];
        substate++;
        miscCount = textFadeSpeed;
    }
    else if (substate == 2)
    {
        fontColor = global.palette[8];
        substate++;
        miscCount = textFadeSpeed;
    }
    else if (substate == 3)
    {
        fontColor = 16777215;
        state = 1;
        miscCount = textLingerTime;
    }
}
else if (state == 1)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        state = 2;
        substate = 0;
    }
}
else if (state == 2)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else if (substate == 0)
    {
        fontColor = global.palette[8];
        substate++;
        miscCount = textFadeSpeed;
    }
    else if (substate == 1)
    {
        fontColor = global.palette[16];
        substate++;
        miscCount = textFadeSpeed;
    }
    else if (substate == 2)
    {
        fontColor = global.palette[29];
        substate++;
        miscCount = textFadeSpeed;
    }
    else if (substate == 3)
    {
        draw_set_colour(c_white);
        
        if ((currText + textAdvance) >= scrollLines)
        {
            instance_destroy();
        }
        else
        {
            state = 3;
            miscCount = 60;
        }
    }
}
else if (state == 3)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        currText += textAdvance;
        state = 0;
        substate = 0;
    }
}
