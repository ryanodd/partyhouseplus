if (state == 0)
{
    if (tWarp > 1)
    {
        tWarp *= 0.9;
    }
    else
    {
        scrBGM(bgm08_boss);
        z = 60;
        state = 10;
    }
}
else if (state == 10)
{
    if (xState == 0)
    {
        if (t++ == 60)
        {
            t = 0;
            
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
    
    ySin += 2;
    
    if (ySin > 360)
        ySin -= 360;
    
    ysp = sin(degtorad(ySin)) * 1.5;
    y += ysp;
    
    if (stateShoot == 0)
    {
        if (tShoot++ == 150)
        {
            tShoot = 0;
            
            if (stateShootPrev == 1)
                stateShoot = scrChoose(1, 2);
            else
                stateShoot = 1;
            
            stateShootPrev = stateShoot;
        }
    }
    else if (stateShoot == 1)
    {
        if (tShoot++ == 24)
        {
            tShoot = 0;
            var sxpos = scrIRandomRange(0, 5);
            var shot = instance_create(x, y, o08_boss03b);
            shot.sxpos = sxpos;
            shot.x += 4 + (8 * (sxpos - 3));
            shot.z = z + 1;
            shot.depth = depth + 1;
            
            with (shot)
                scr08_perspective();
            
            stepShoot++;
            
            if (stepShoot == 4)
            {
                tShoot = scrChoose(0, 30, 90);
                stepShoot = 0;
                stateShoot = 0;
            }
        }
    }
    else if (stateShoot == 2)
    {
        if (tShoot++ == 20)
        {
            tShoot = 0;
            
            while (sX == sXPrev)
                sX = 16 + (scrIRandom(5) * 32);
            
            sXPrev = sX;
            
            while (sY == sYPrev)
                sY = 16 + (scrIRandom(3) * 32);
            
            sYPrev = sY;
            scr08_enemyShoot(0, x, y, z, sX, sY);
            stepShoot++;
            
            if (stepShoot == 2)
            {
                tShoot = scrChoose(0, 30);
                stepShoot = 0;
                stateShoot = 0;
            }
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
    }
}
else if (image_index >= 4)
{
    image_index = 2;
}

scr08_perspective();
