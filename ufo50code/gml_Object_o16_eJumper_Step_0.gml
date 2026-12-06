if (state == 0)
{
    if (t++ == 20)
    {
        t = 0;
        ySpeed = -2;
        yy = y;
        image_index = 1;
        
        if (!position_meeting(x + 8 + (16 * face), y + 24, oBlockSq))
            face = -face;
        
        state++;
    }
}
else if (state == 1)
{
    ySpeed += 0.08;
    yy += ySpeed;
    
    if (t++ == 2)
    {
        t = 0;
        
        if (!place_meeting(x, yy, oBlockPar))
        {
            y = yy;
        }
        else
        {
            y = floor(y);
            
            while (!place_meeting(x, y + 1, oBlockPar))
                y++;
            
            image_index = 0;
        }
        
        if (step < 16)
        {
            if (place_meeting(x + (4 * face), y, oBlockPar))
                face = -face;
            
            x += (2 * face);
            step++;
        }
        else
        {
            step = 0;
            state = 0;
        }
    }
}
