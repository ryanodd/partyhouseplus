if (abs(xx - xPos[pos]) > 0.5)
    xx -= ((xx - xPos[pos]) * 0.1);
else
    xx = xPos[pos];

if (abs(yy - yPos[pos]) > 0.5)
    yy -= ((yy - yPos[pos]) * 0.1);
else
    yy = yPos[pos];

if (state == 0)
{
    if (abs(xw) > 0.5)
        xw *= 0.93;
    else
        xw = 0;
    
    if (abs(yw) > 0.5)
        yw *= 0.93;
    else
        yw = 0;
}

if (state == 10)
{
    xw = scrChoose(-1, 0, 0, 0, 1);
    yw = scrChoose(-1, 0, 0, 0, 1);
    t = ++t % tPunch;
    
    if (t == 0)
    {
        with (o31_Mas)
            scrSfx(soundSlorpPunch, 50, false, false);
        
        xw = 0;
        yw = 0;
        spd = 7;
        var p = scr31_pFind(x, y, 0);
        
        if (p != -1)
        {
            dir = point_direction(x, y, p.x, p.y - 8);
            dir = scrQuantize(dir, 10);
        }
        else
        {
            dir = 270;
        }
        
        if (!doubleCheck && scrIRandom(2) == 0)
        {
            if (face == 1)
            {
                with (dad)
                {
                    x = xcc - 24;
                    image_index = 1;
                    xc = xcc - 8;
                }
            }
            else
            {
                with (dad)
                {
                    x = xcc + 24;
                    image_index = 2;
                    xc = xcc + 8;
                }
            }
            
            with (oHand)
            {
                depth = -250;
                t = 0;
                state = 10;
                pos = 1;
                image_index = 2;
                sineActive = false;
                doubleCheck = true;
            }
        }
        else
        {
            with (dad)
            {
                image_index = 0;
                x = xcc;
                xc = xcc;
            }
        }
        
        state = 11;
    }
}
else if (state == 11)
{
    if (spd >= -7)
    {
        xw += lengthdir_x(spd, dir);
        yw += lengthdir_y(spd, dir);
        spd -= 0.15;
    }
    else
    {
        image_index = 0;
        pos = 0;
        sineActive = true;
        sine = 90;
        
        if (instance_exists(dad))
        {
            dad.state = 0;
            dad.t = 0;
        }
        
        depth = -10;
        state = 0;
    }
}

if (state == 20)
{
    if (t++ == (tPunch + 5))
    {
        t = 0;
        pos = 0;
        state = 0;
    }
}
else if (state == 30)
{
}

if (sineActive)
{
    ysine += 8;
    
    if (ysine > 360)
        ysine -= 360;
    
    ys += (sin(degtorad(ysine)) * 0.4);
}
else if (abs(ys) > 0.5)
{
    ys *= 0.98;
}
else
{
    ys = 0;
}

x = round(xx + xw);
y = round(yy + ys + yw);
