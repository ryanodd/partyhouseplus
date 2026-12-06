event_inherited();

if (state != 1)
    exit;

if (instance_exists(oPlayer))
{
    if (side == -1)
    {
        if (oPlayer.x > x)
            xsp = -2;
    }
    else if (oPlayer.x < x)
    {
        xsp = 2;
    }
}

ysp = 0;
yDly = 30;
