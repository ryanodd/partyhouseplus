if (activeState == STATE_FROZEN)
    exit;

if (state == 10)
{
    t++;
    
    if ((t == 20 && scrIRandomRange(0, 1) == 0) || t >= 40)
    {
        t = 0;
        
        if (instance_exists(o24_Player))
        {
            if (o24_Player.x < x)
                face = -1;
            else
                face = 1;
        }
        
        if (rPre == 2)
            r = scrChoose(0, 1);
        else
            r = scrChoose(0, 1, 2, 2);
        
        rPre = r;
        mdir = scrChoose(-1, 1);
        
        if (r == 0)
        {
            image_index = 1;
            state = 40;
        }
        else if (r == 1)
        {
            image_index = 5;
            state = 50;
        }
        else if (r == 2)
        {
            xsp = 0;
            xx = x;
            image_index = 7;
            state = 60;
        }
    }
}
else if (state == 20)
{
    xx += xsp;
    
    if (xsp < 0)
        x = ceil(xx);
    else
        x = floor(xx);
    
    ysp += 0.2;
    yy += ysp;
    y = floor(yy);
    
    if (yy >= yLow)
    {
        if (ysp > 2)
        {
            with (o24_Mas)
            {
                scrSfx(soundEnemyLandHard, 80);
                tScreenShake = 10;
            }
        }
        
        ysp = 0;
        yy = yLow;
        y = yy;
        invincible = 0;
        image_index = 5;
        state++;
    }
}
else if (state == 21)
{
    if (t++ > 20)
    {
        t = 0;
        
        if (scrIRandomRange(0, 1) == 0)
        {
            image_index = 1;
            state = 40;
        }
        else
        {
            image_index = 0;
            state = 10;
        }
    }
}
else if (state == 40)
{
    if (t++ >= 7)
    {
        t = 0;
        image_index += mdir;
        
        if (image_index < 1)
            image_index = 4;
        else if (image_index >= 5)
            image_index = 1;
        
        if (mdir == 1)
            x += (8 * face);
        else
            x -= (4 * face);
        
        if (step++ >= 8)
        {
            step = 0;
            image_index = 0;
            state = 10;
        }
    }
}
else if (state == 50)
{
    if (t++ >= 20)
    {
        t = 0;
        xx = x;
        yy = y;
        xsp = 0;
        
        if (instance_exists(o24_Player))
        {
            xsp = (o24_Player.x - x) / 79;
            xsp = clamp(xsp, -2, 2);
        }
        
        ysp = -8;
        image_index = 6;
        state = 20;
    }
}
else if (state == 60)
{
    t++;
    
    if (t < 40 && (t % 10) == 0)
        x -= face;
    
    if (t == 40)
    {
        with (o24_Mas)
            scrSfx(soundSlasherAttack, 50);
        
        image_index++;
    }
    else if (t == 45)
    {
        t = 0;
        image_index++;
        wpn = instance_create(x + (72 * face), yLow + 40, o24__eBulletPar);
        wpn.dest = false;
        wpn.deletable = false;
        wpn.sprite_index = s24_eBounce;
        wpn.visible = false;
        state++;
    }
}
else if (state == 61)
{
    t++;
    
    if (t < 30)
    {
        x += face;
        
        if (instance_exists(wpn))
            wpn.x = x + (72 * face);
    }
    
    if (t >= 90)
    {
        t = 0;
        
        if (instance_exists(wpn))
        {
            with (wpn)
                instance_destroy();
        }
        
        image_index = 0;
        state = 10;
    }
}

if (currRecoil < 3)
{
    if (life <= dmgRecoil[currRecoil])
    {
        if (state == 10 || state == 21 || state == 40)
        {
            currRecoil++;
            t = 0;
            
            if (instance_exists(o24_Player))
            {
                if (o24_Player.x < x)
                    face = -1;
                else
                    face = 1;
            }
            
            xx = x;
            yy = y;
            ysp = -2;
            xsp = -4 * face;
            image_index = 6;
            state = 20;
        }
    }
}

xx = clamp(xx, 7320, 7976);
x = clamp(x, 7320, 7976);
