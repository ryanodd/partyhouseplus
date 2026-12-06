if (state == 0)
{
    if (tWarp > 1)
    {
        tWarp *= 0.9;
    }
    else
    {
        scrBGM(bgm08_boss);
        
        for (var i = 0; i < 3; i++)
        {
            var _rot = rot + (120 * i);
            var _x = x + lengthdir_x(nSiz, _rot);
            var _y = y + lengthdir_y(nSiz, _rot);
            node[i] = instance_create(_x, _y, o08_boss01b);
        }
        
        z = 60;
        state = 10;
    }
}
else if (state == 10)
{
    if (xState == 0)
    {
        if ((++t % 60) == 0)
        {
            while (xPos == xPosPre)
                xPos = scrChoose(32, 96, 160);
            
            xPosPre = xPos;
            
            if (x > xPos)
                xDir = -1;
            else
                xDir = 1;
            
            xState = 1;
        }
    }
    else if (xState == 1)
    {
        if (xDir == -1)
        {
            if (x > xPos)
            {
                xsp -= 0.01;
                x += xsp;
            }
            else
            {
                x = xPos;
                xsp = 0;
                xState = 0;
            }
        }
        else if (x < xPos)
        {
            xsp += 0.01;
            x += xsp;
        }
        else
        {
            x = xPos;
            xsp = 0;
            xState = 0;
        }
    }
    
    ySin = scrWrap(ySin + 2, 360);
    ysp = dsin(ySin);
    y += ysp;
    nSin = scrWrap(nSin + 2, 360);
    nSiz += (dsin(nSin) * 0.5);
    rot = scrWrap(rot - 1, 360);
    
    for (var i = 0; i < 3; i++)
    {
        node[i].x = x + lengthdir_x(nSiz, rot + (120 * i));
        node[i].y = y + lengthdir_y(nSiz, rot + (120 * i));
    }
    
    if (tShoot++ == 150)
    {
        tShoot = scrChoose(0, 30, 90);
        
        with (node[scrChoose(0, 1, 2)])
        {
            image_speed = 1/3;
            state = 1;
        }
    }
}

if (iimg == 0)
{
    if (image_index >= 2)
        image_index = 0;
    
    if (life <= 50)
    {
        iimg = 2;
        image_index += 2;
        
        if (image_index >= 4)
            image_index = 2;
        
        for (var i = 0; i < 3; i++)
        {
            with (node[i])
            {
                iimg = 2;
                image_index += 2;
            }
        }
    }
}
else if (image_index >= 4)
{
    image_index = 2;
}

scr08_perspective();
