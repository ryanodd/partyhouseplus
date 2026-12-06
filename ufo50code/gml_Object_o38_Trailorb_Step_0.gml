if (!active)
    exit;

if (t++ == 1)
{
    t = 0;
    
    if (!place_meeting(x + lengthdir_x(1, dir - 90), y + lengthdir_y(1, dir - 90), oBlockPar))
    {
        dir -= 90;
    }
    else if (place_meeting(x + lengthdir_x(1, dir), y + lengthdir_y(1, dir), oBlockPar))
    {
        var c = 0;
        
        while (place_meeting(x + lengthdir_x(1, dir), y + lengthdir_y(1, dir), oBlockPar))
        {
            dir += 90;
            c++;
            
            if (c > 4)
                instance_destroy();
        }
    }
    
    x += lengthdir_x(1, dir);
    y += lengthdir_y(1, dir);
    
    if (tt++ >= 40)
    {
        tt = 0;
        
        if (damageValue == 0)
            damageValue = 4;
        else
            damageValue = 0;
    }
}

image_index %= 3;
