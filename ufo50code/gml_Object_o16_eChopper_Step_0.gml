if (state == 0)
{
    if (spd == 1 && track == 0 && scrOnScreenEx(0))
    {
        if (instance_exists(oPlayer))
        {
            if ((dir % 180) == 0)
            {
                if (y == oPlayer.y)
                {
                    spd = 2;
                    image_speed = 1/3;
                    image_index = floor(image_index);
                    
                    if (oPlayer.x < x)
                        tdir = 180;
                    else
                        tdir = 0;
                    
                    if (dir != tdir)
                    {
                        dir = tdir;
                        track = 1;
                    }
                    
                    state = 1;
                    exit;
                }
            }
            else if (x == oPlayer.x)
            {
                spd = 2;
                image_speed = 1/3;
                image_index = floor(image_index);
                
                if (oPlayer.y < y)
                    tdir = 90;
                else
                    tdir = 270;
                
                if (dir != tdir)
                {
                    dir = tdir;
                    track = 1;
                }
                
                state = 1;
                exit;
            }
        }
    }
    
    repeat (spd)
    {
        var xx = x + lengthdir_x(1, dir);
        var yy = y + lengthdir_y(1, dir);
        var turn = false;
        var wall = collision_rectangle(xx, yy, xx + 15, yy + 15, oBlockSq, 0, 1);
        
        if (wall)
        {
            if (!(wall.object_index == o16_SoftplatA || wall.object_index == o16_SoftplatB))
                turn = true;
        }
        
        if (!turn)
        {
            x += lengthdir_x(1, dir);
            y += lengthdir_y(1, dir);
        }
        else if (spd == 2)
        {
            if (track == 0)
            {
                track = 2;
                dir = scrWrap(dir - (90 * face), 360);
            }
            else if (track == 1)
            {
                track = 2;
                dir = scrWrap(dir + 180, 360);
            }
            else
            {
                track = 0;
                dir = scrWrap(dir - (90 * face), 360);
            }
            
            spd = 1;
            image_speed = 0.1;
            image_index = floor(image_index);
        }
        else
        {
            if (track == 2)
                track = 0;
            
            dir = scrWrap(dir - (90 * face), 360);
        }
    }
}
else if (state == 1)
{
    if (t++ >= 15)
    {
        t = 0;
        state = 0;
    }
}
