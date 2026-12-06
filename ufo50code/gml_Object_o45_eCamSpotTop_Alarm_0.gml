if (instance_exists(oTextBox))
{
    alarm[0] = moveTime;
    exit;
}

if (state == 0)
{
    x += 16;
    
    if (x >= (origX + 48))
    {
        state = 1;
        alarm[0] = moveTime;
    }
    else if (x == origX)
    {
        alarm[0] = moveTime;
    }
    else
    {
        alarm[0] = 10;
    }
}
else
{
    x -= 16;
    
    if (x <= (origX - 48))
    {
        state = 0;
        alarm[0] = moveTime;
    }
    else if (x == origX)
    {
        alarm[0] = moveTime;
    }
    else
    {
        alarm[0] = 10;
    }
}
