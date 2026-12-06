if (!active)
    exit;

if (state == 0)
{
    if (t++ == 8)
    {
        t = 0;
        
        if (instance_place(x + (6 * face), y, oBlockPar) || !(instance_position(x + (9 * face), y + 16, oBlockPar) || instance_position(x + (9 * face), y + 16, oCliff)))
            face *= -1;
        
        x += (4 * face);
        
        if ((x % 4) != 0)
        {
            var xRef = floor(x / 4) * 4;
            
            if (x < xRef)
                x++;
            else
                x--;
        }
        
        image_index++;
        
        if (tt++ >= 11)
        {
            tt = 0;
            state++;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 60)
    {
        t = 0;
        state = 0;
    }
}
