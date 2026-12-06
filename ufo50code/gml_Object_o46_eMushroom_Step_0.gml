event_inherited();

if (state < 0)
    exit;

if (photoed == true)
    exit;

if (state == 0)
{
    if (t++ >= 40)
    {
        t = 0;
        image_index++;
        state++;
    }
}
else if (state == 1)
{
    if (t++ >= 15)
    {
        t = 0;
        yy = y;
        ysp = -3;
        image_index = 0;
        state++;
    }
}
else if (state == 2)
{
    ysp += 0.1;
    
    if (!place_meeting(x, yy + ysp, oBlockPar))
    {
        yy += ysp;
        y = round(yy);
    }
    else
    {
        y = floor(y);
        
        while (!place_meeting(x, y + 1, oBlockPar))
            y++;
        
        state = 0;
    }
}
