if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (abs(x - oPlayer.x) <= 80)
        {
            image_index = 1;
            state++;
        }
    }
}
else if (state == 1)
{
    if (t++ == 10)
    {
        t = 0;
        ysp = -(5.6 * dir);
        image_index = 2;
        state = 2;
    }
}
else if (state == 2)
{
    if (dir == 1)
    {
        if ((ysp + 0.2) < 0.5)
            ysp += 0.2;
        else
            ysp = 0.5;
    }
    else if ((ysp - 0.2) > -0.5)
    {
        ysp -= 0.2;
    }
    else
    {
        ysp = -0.5;
    }
    
    if ((dir == 1 && ysp < 0) || (dir == -1 && ysp > 0))
    {
        if (!place_meeting(x, yy + ysp, oBlockPar))
            yy += ysp;
        
        y = ceil(yy);
    }
    else
    {
        image_index = 3;
        var gnd = instance_place(x, yy + ysp, oBlockPar);
        
        if (!gnd)
        {
            yy += ysp;
            y = floor(yy);
        }
        else
        {
            if (dir == 1)
                y = gnd.y - 16;
            else
                y = gnd.y + 16;
            
            image_index = 0;
            t = 0;
            state = 3;
            exit;
        }
        
        if ((y % 16) == 0)
        {
            if (instance_exists(oPlayer) && !place_meeting(x, y + sign(ysp), oBlockPar) && instance_number(o16_Bullet05) < 8)
            {
                with (o16_Mas)
                    scrSfx(soundKrakLaser, 40);
                
                var bul = instance_create(x + 12, y + 12, o16_Bullet05);
                
                if (oPlayer.x < x)
                {
                    bul.xdir = -1;
                    bul.x -= 8;
                    bul.xx = bul.x;
                }
                
                if (dir == -1)
                {
                    bul.ydir = -1;
                    bul.y -= 8;
                    bul.yy = bul.y;
                }
                
                state = 10;
            }
        }
    }
}
else if (state == 3)
{
    if (t++ == 20)
    {
        t = 0;
        state = 0;
    }
}
else if (state == 10)
{
    if (t++ == 10)
    {
        t = 0;
        yy += sign(ysp);
        state = 2;
    }
}
