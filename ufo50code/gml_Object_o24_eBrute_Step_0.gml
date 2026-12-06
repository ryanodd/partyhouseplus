if (activeState == STATE_INACTIVE)
    exit;

if (t++ >= 8)
{
    t = 0;
    image_index++;
    
    if (place_meeting(x + (8 * mdir), y, oBlockPar) || !(position_meeting(x + (27 * mdir), y + 40, oBlockPar) || position_meeting(x + (27 * mdir), y + 32, oCliff)))
        mdir *= -1;
    
    x += (4 * mdir);
}
