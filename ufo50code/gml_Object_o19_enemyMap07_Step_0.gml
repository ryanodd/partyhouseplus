if (!active)
    exit;

if (state == 0)
{
    if (t++ >= 20)
    {
        t = 0;
        
        if (scrIRandomRange(0, 3) != 0)
        {
            if (place_meeting(x - 16, y, oBlockPar) || !place_meeting(x - 16, y + 16, oBlockPar))
                dir = 1;
            else if (place_meeting(x + 16, y, oBlockPar) || !place_meeting(x + 16, y + 16, oBlockPar))
                dir = -1;
            else
                dir = scrChoose(-1, 1);
            
            state = 1;
        }
        else
        {
            image_index = 2;
            state = 2;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 2)
    {
        t = 0;
        
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
        
        x += (dir * 2);
        step++;
        
        if (step > 7)
        {
            step = 0;
            state = 0;
        }
    }
}
else if (state == 2)
{
    if (t++ >= 10)
    {
        t = 0;
        ysp = -2;
        image_index = 3;
        shot = false;
        state = 3;
    }
}
else if (state == 3)
{
    ysp += 0.02;
    
    if (ysp < 0)
    {
        if (!place_meeting(x, y + ysp, oBlockPar))
            y += ysp;
    }
    else
    {
        if (!shot)
        {
            shot = true;
            
            if (instance_exists(o19_Lizard))
            {
                if (!o19_Lizard.misty)
                {
                    var dist = point_distance(x, y, o19_Lizard.x, o19_Lizard.y);
                    
                    if (instance_number(o19_bullet1) < 3 && dist <= 192 && dist >= 32)
                    {
                        if (instance_exists(o19_Mas))
                            scrSfx(o19_Mas.soundMapEnemyShot, 20);
                        
                        var xOff = o19_Lizard.xspeed * 48;
                        var yOff = o19_Lizard.yspeed * 48;
                        var adir = point_direction(x, y, o19_Lizard.x + xOff, o19_Lizard.y + yOff);
                        adir = round(adir / 15) * 15;
                        var bul = instance_create(x + lengthdir_x(4, adir), y + lengthdir_y(4, adir), o19_bullet1);
                        bul.dir = adir;
                        bul.dmg = 400;
                    }
                }
            }
        }
        
        if (!place_meeting(x, y + ysp, oBlockPar))
        {
            y += ysp;
        }
        else
        {
            y = floor(y);
            
            while (!place_meeting(x, y + 1, oBlockPar))
                y++;
            
            image_index = 2;
            state++;
        }
    }
}
else if (state == 4)
{
    if (t++ >= 10)
    {
        t = 0;
        image_index = 0;
        state = 0;
    }
}
