if (track)
{
    if (verify(oPlayer))
    {
        if (x > oPlayer.x)
        {
            if (xsp > 0)
                xsp *= 0.7;
            
            xsp -= 0.15;
        }
        else
        {
            if (xsp < 0)
                xsp *= 0.7;
            
            xsp += 0.15;
        }
        
        if (y > oPlayer.y)
        {
            if (ysp > 0)
                ysp *= 0.7;
            
            ysp -= 0.15;
        }
        else
        {
            if (ysp < 0)
                ysp *= 0.7;
            
            ysp += 0.15;
        }
        
        xx += xsp;
        yy += ysp;
        x = round(xx);
        y = round(yy);
    }
    else
    {
        xsp = 0;
        ysp = 0;
        track = false;
    }
}
