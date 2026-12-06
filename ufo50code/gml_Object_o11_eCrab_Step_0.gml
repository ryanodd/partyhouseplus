if (!active)
    exit;

if (state == 0)
{
    if (t++ >= 12)
    {
        t = 0;
        
        if (instance_place(x + (8 * face), y, oBlockPar) || !(instance_position(x + (9 * face), y + 16, oBlockPar) || instance_position(x + (9 * face), y + 16, oCliff)))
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
        
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
        
        if (instance_exists(oPlayer))
        {
            var pCount = instance_number(oPlayer);
            
            for (var i = 0; i < pCount; i++)
            {
                var p = instance_find(oPlayer, i);
                
                if (abs(p.x - x) < 64 && (p.state == 1 || p.state == 2))
                {
                    image_index = 2;
                    t = 0;
                    state++;
                    break;
                }
            }
        }
    }
}
else if (state == 1)
{
    if (t++ >= 60)
    {
        t = 0;
        
        if (instance_exists(oPlayer))
        {
            if (abs(oPlayer.x - x) >= 64 || oPlayer.state == 0)
            {
                image_index = 0;
                t = 0;
                state = 0;
            }
        }
    }
}
