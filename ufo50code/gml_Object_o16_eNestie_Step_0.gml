if (state == 0)
{
    if (t++ == 1)
    {
        t = 0;
        y += (4 * ydir);
        
        if ((y % 16) == 0)
        {
            var l = false;
            
            if (place_meeting(x, y + ydir, oBlockPar))
                l = true;
            
            if (instance_exists(oPlayer))
            {
                if ((ydir == -1 && y <= oPlayer.y) || (ydir == 1 && y >= oPlayer.y))
                    l = true;
            }
            
            if (l)
                state++;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 30)
    {
        t = 0;
        state++;
    }
}
else if (state == 2)
{
    if (t++ == 1)
    {
        t = 0;
        
        if (!place_meeting(x + face, y, oBlockSq))
            x += (4 * face);
        else
            scr16_eDamage(1);
    }
}

if (place_meeting(x, y, oBlockSq))
    scr16_eDamage(99);
