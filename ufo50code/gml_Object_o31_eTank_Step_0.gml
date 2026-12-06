xAim1[0] = x + 14;
xAim1[1] = x + 50;
yAim1 = y + 8;
xAim2 = x + 32;
yAim2 = y + 48;

if (stateM == 0)
{
    if (tA++ >= 120)
    {
        with (o31_Mas)
            scrSfx(soundTankShootA, 50, false, false);
        
        tA = 0;
        var p = scr31_pFind(xAim2, yAim2, 1);
        
        if (p != -1)
        {
            var bdir = point_direction(xAim2, yAim2, p.x, p.y - 8);
            bdir += scrIRandomRange(-15, 15);
            bdir = scrQuantize(bdir, 5);
            bdir = clamp(bdir, 200, 340);
            var bullet = instance_create(xAim2, yAim2, o31_eBullet3);
            bullet.direction = bdir;
            bullet.speed = 2;
            bullet.p = p;
        }
    }
    
    if (stateB == 0)
    {
        if (tB < 210)
        {
            tB++;
        }
        else
        {
            tB = 0;
            stateB = 1;
        }
    }
    else if (stateB == 1)
    {
        if (tB < 20)
        {
            tB++;
        }
        else
        {
            tB = 0;
            stateB = 2;
        }
    }
    else if (stateB == 2)
    {
        if (stepB < 6)
        {
            if (tB < 4)
            {
                tB++;
            }
            else
            {
                with (o31_Mas)
                    scrSfx(soundTankShootB, 40);
                
                tB = 0;
                stepB++;
                var bdir = 100 - (stepB * 20);
                var bullet = instance_create(xAim1[0], yAim1, o31_eBullet1);
                bullet.direction = 270 - bdir;
                bullet.speed = 2.5;
                bullet = instance_create(xAim1[1], yAim1, o31_eBullet1);
                bullet.direction = 270 + bdir;
                bullet.speed = 2.5;
                
                for (var i = 0; i < 2; i++)
                {
                    fx = scrFX(s31_Flare, 1, xAim1[i], yAim1);
                    fx.depth = -260;
                }
            }
        }
        else
        {
            stepB = 0;
            stateB = 0;
        }
    }
    
    if (tM < 180)
    {
        tM++;
    }
    else if (stateB == 0)
    {
        tM = 0;
        
        if (pos == 0)
            mDir = 1;
        else if (pos == 2)
            mDir = -1;
        else
            mDir = scrChoose(-1, 1);
        
        face = mDir;
        sprite_index = s31_eTankDash;
        xLen = x + (mDir * 64);
        stateM = 1;
    }
}
else if (stateM == 1)
{
    if (stepM < 30)
    {
        stepM++;
        x += ((xLen - x) * 0.13);
    }
    else
    {
        x = xLen;
        pos += mDir;
        stepM = 0;
        face = 1;
        sprite_index = s31_eTank;
        stateM = 0;
    }
}
