event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (t++ == 15)
    {
        t = 0;
        image_index++;
        
        if (place_meeting(x + (4 * face), y, oBlockPar) || !place_meeting(x + (30 * face), y + 8, oBlockPar))
            face *= -1;
        
        x += (face * 2);
    }
}
