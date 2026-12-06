if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (abs(x - oPlayer.x) < 64)
        {
            scrSfx(sfx_crumble01, 70);
            image_speed = 0.2;
            state++;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 10)
    {
        t = 0;
        ysp = -2;
        dir = scrIRandomRange(-1, 1);
        
        while (dir == dirP)
            dir = scrIRandomRange(-1, 1);
        
        dirP = dir;
        
        if (dir != 0)
            scrSfx(sfx_crumble01, 50, false, false);
        
        state++;
    }
}
else if (state == 2)
{
    if (!place_meeting(x + dir, y, oBlockPar))
        x += dir;
    else
        dir *= -1;
    
    ysp += 0.2;
    
    if (!place_meeting(x, y + ysp, oBlockPar))
    {
        y += ysp;
    }
    else
    {
        y = ceil(y);
        
        while (!place_meeting(x, y + 1, oBlockPar))
            y++;
        
        state = 1;
    }
}
