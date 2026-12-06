event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (state == 0)
{
    if (!place_meeting(x + 1, y, oBlockPar))
        face = -1;
    
    state++;
}
else if (state == 1)
{
    if (t++ >= 10)
    {
        t = 0;
        
        if (!position_meeting(x + (16 * face), y + (8 * ydir), oBlockPar) || place_meeting(x, y + ydir, oBlockPar))
            ydir *= -1;
        
        image_index++;
        y += (ydir * 4);
    }
}
