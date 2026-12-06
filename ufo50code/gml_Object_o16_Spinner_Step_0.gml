if (state == 0)
{
    if (t++ >= 2)
    {
        t = 0;
        
        if ((dir % 90) == 0)
        {
            x += lengthdir_x(1, dir);
            y += lengthdir_y(1, dir);
        }
        else if (dir == 45)
        {
            x++;
            y--;
        }
        else if (dir == 135)
        {
            x--;
            y--;
        }
        else if (dir == 225)
        {
            x--;
            y++;
        }
        else
        {
            x++;
            y++;
        }
        
        if ((x % 4) == 0 && (y % 4) == 0)
        {
            if (place_meeting(x + lengthdir_x(5, dir), y + lengthdir_y(5, dir), oBlockPar))
            {
                dir = scrWrap(dir + 180, 360);
                state++;
            }
        }
    }
}
else if (state == 1)
{
    if (t++ >= 25)
    {
        t = 0;
        state = 0;
    }
}
