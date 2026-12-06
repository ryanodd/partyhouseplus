if (state == 0)
{
    if (scrOnScreenEx(16))
        state = 5;
}
else if (state == 5)
{
    if (t++ == 20)
    {
        t = 0;
        
        if (instance_exists(oPlayer))
        {
            var xdist = abs((x + 8) - oPlayer.x);
            
            if ((xdist <= 40 || pstate == 20) && (y + 16) == oPlayer.y && xdist <= 160)
            {
                face = scrChoose(-1, 1);
                image_index = 1;
                step = scrChoose(0, 2, 4, 6);
                state = 10;
            }
            else
            {
                image_index = 3;
                xx = x;
                yy = y;
                ysp = -(jheight * 0.5);
                var yspt = ysp;
                var yt = y;
                atime = 0;
                var yTest;
                
                if (oPlayer.dir != 90)
                    yTest = y;
                else
                    yTest = oPlayer.y - 16;
                
                while (yspt <= 0 || yt < yTest)
                {
                    yspt += (jheight / jtime);
                    yt += yspt;
                    atime++;
                }
                
                var xDiff = (round(oPlayer.x / 16) * 16) - x;
                
                if (oPlayer.x > x)
                    xDiff -= 16;
                
                xDiff = clamp(xDiff, -80, 80);
                xsp = xDiff / atime;
                state = 20;
            }
            
            pstate = state;
        }
    }
}
else if (state == 10)
{
    if (t++ == 6)
    {
        t = 0;
        step++;
        
        if (image_index == 1)
            image_index = 2;
        else
            image_index = 1;
        
        if (!place_meeting(x + (8 * face), y, oBlockPar) && position_meeting(x + 16 + (20 * face), y + 40, oBlockPar) && step <= 8)
        {
            x += (8 * face);
        }
        else
        {
            image_index = 0;
            state = 5;
        }
    }
}
else if (state == 20)
{
    if (t++ == 24)
    {
        if (scrOnScreenEx(0))
        {
            with (o16_Mas)
                scrSfx(soundStomperJump, 40);
        }
        
        t = 0;
        image_index = 4;
        state = 21;
    }
}
else if (state == 21)
{
    if (t++ == 3)
    {
        t = 0;
        
        if (image_index == 4)
            image_index = 5;
        else
            image_index = 4;
    }
    
    if (!place_meeting(xx + xsp + (sign(xsp) * 4), y, oBlockPar))
        xx += xsp;
    
    x = round(xx);
    ysp += (jheight / jtime);
    var gnd = instance_place(x, yy + ysp, oBlockPar);
    
    if (ysp <= 0)
    {
        if (!gnd)
        {
            yy += ysp;
            y = ceil(yy);
        }
    }
    else if (!gnd)
    {
        yy += ysp;
        y = floor(yy);
    }
    else
    {
        t = 0;
        image_index = 3;
        y = gnd.y - 32;
        x = round(x / 8) * 8;
        state = 22;
    }
}
else if (state == 22)
{
    if (t++ == 8)
    {
        t = 0;
        image_index = 0;
        state = 5;
    }
}
