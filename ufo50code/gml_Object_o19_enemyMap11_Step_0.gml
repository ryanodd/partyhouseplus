if (!active)
    exit;

if (state == 0)
{
    if (tImg-- <= 0)
    {
        tImg = scrChoose(30, 120, 180, 240);
        
        while (tImg == tPrev)
            tImg = scrChoose(20, 120, 180, 240);
        
        tPrev = tImg;
    }
    
    if (instance_exists(o19_Lizard))
    {
        if (!o19_Lizard.misty)
        {
            if (point_distance(x, y, o19_Lizard.x, o19_Lizard.y) < 96)
            {
                if (t++ >= 60)
                {
                    t = 20;
                    tImg = 0;
                    var num = scrChoose(1, 2);
                    
                    for (var i = 0; i < num; i++)
                    {
                        var o = instance_create(x + scrIRandomRange(-8, 8), y + scrIRandomRange(-8, 8), o19_enemyMap11);
                        o.xx = o.x;
                        o.yy = o.y;
                        o.t = 20;
                        o.state = 1;
                    }
                    
                    x += scrIRandomRange(-8, 8);
                    y += scrIRandomRange(-8, 8);
                    xx = x;
                    yy = y;
                    state++;
                }
            }
            else
            {
                t = 0;
            }
        }
    }
}
else if (state == 1)
{
    if (tImg++ >= 4)
    {
        tImg = 0;
        
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
    }
    
    if (t-- <= 0)
    {
        t = scrChoose(30, 60, 120);
        xAim = x + (scrIRandomRange(32, 96) * scrChoose(-1, 1));
        yAim = y + (scrIRandomRange(32, 96) * scrChoose(-1, 1));
        
        if (instance_exists(o19_Lizard))
        {
            if (!o19_Lizard.misty)
            {
                xAim = o19_Lizard.x;
                yAim = o19_Lizard.y;
                xAim += (scrIRandomRange(-3, 3) * 16);
                yAim += (scrIRandomRange(-3, 3) * 16);
            }
        }
    }
    
    if (abs(x - xAim) > 16)
    {
        if (x < xAim)
        {
            xsp += acc;
            face = 1;
        }
        else
        {
            xsp -= acc;
            face = -1;
        }
    }
    else if (abs(xsp) > 0.01)
    {
        xsp *= 0.99;
    }
    else
    {
        xsp = 0;
    }
    
    if (abs(y - yAim) > 16)
    {
        if (y < yAim)
            ysp += acc;
        else
            ysp -= acc;
    }
    else if (abs(ysp) > 0.01)
    {
        ysp *= 0.99;
    }
    else
    {
        ysp = 0;
    }
    
    if (tBoost++ >= 60)
    {
        tBoost = 0;
        
        if (scrIRandomRange(0, 4) == 0)
            xsp2 = face * 2;
    }
    
    if (xsp2 != 0)
    {
        xsp2 *= 0.95;
        
        if (abs(xsp2) < 0.1)
            xsp2 = 0;
    }
    
    xsp = clamp(xsp, -1, 1);
    ysp = clamp(ysp, -1, 1);
    xx += (xsp + xsp2);
    yy += ysp;
    
    if (xsp < 0)
        x = ceil(xx);
    else
        x = floor(xx);
    
    if (ysp < 0)
        y = ceil(yy);
    else
        y = floor(yy);
    
    if (tDespawn++ >= 600)
        instance_destroy();
}
