if (shift == 0)
{
    if (life != 2)
    {
        if (z != 0)
        {
            if (x == 16)
                xDir = 1;
            else if (x == 176)
                xDir = -1;
            else
                xDir = scrChoose(-1, 1);
            
            shift++;
        }
        else if (instance_exists(oPlayer))
        {
            if (x == 16)
                xDir = 1;
            else if (x == 176)
                xDir = -1;
            else if (x < oPlayer.x)
                xDir = -1;
            else
                xDir = 1;
            
            shift++;
        }
    }
}
else if (shift == 1)
{
    x += (xDir * 4);
    
    if (tShift++ == 7)
        shift++;
}

event_inherited();
