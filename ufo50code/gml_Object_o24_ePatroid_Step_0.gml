if (activeState == STATE_INACTIVE)
    exit;

if (activeState == STATE_FROZEN)
    exit;

if (state == 0)
{
    if (t++ >= 15)
    {
        t = 0;
        image_index++;
        x += (mdir * 4);
        var _x = x + (17 * mdir);
        var _y = y + 16;
        
        if ((!position_meeting(_x, _y, oBlockPar) && !position_meeting(_x, _y, oCliff)) || place_meeting(x + (12 * mdir), y, oBlockPar))
            mdir *= -1;
    }
}
else if (state == 1)
{
    if (t++ >= 180)
    {
        t = 0;
        invincible = 0;
        dangerous = true;
        sprite_index = s24_ePatroid;
        depth = -15;
        state = 0;
    }
}
