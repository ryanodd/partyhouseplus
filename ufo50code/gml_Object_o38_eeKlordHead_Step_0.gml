if (camera_get_view_y(view_get_camera(0)) == -3000)
    active = true;

event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (tBGMTrig == 0)
    {
        scrBGM(bgm38_stingBoss, false);
        tBGMTrig = -1;
    }
    
    if (t++ >= 420)
    {
        t = 0;
        var _xStart = camera_get_view_x(view_get_camera(0)) + 384 + 128;
        tank = instance_create(_xStart, camera_get_view_y(view_get_camera(0)) + 160, o38_eeKlordTank);
        tank.head = id;
        tank.depth = depth + 10;
        x = _xStart;
        visible = true;
        state = 1;
    }
    
    exit;
}

if (state < 100)
{
    siner += 2;
    
    if (siner >= 360)
        siner -= 360;
    
    ySine += (dsin(siner) * 0.1);
    
    if (state >= 10)
    {
        if (tDir++ >= 30)
        {
            tDir = 0;
            
            if (instance_exists(oPlayer))
            {
                var pdir = point_direction(x, y, oPlayer.x, oPlayer.y);
                
                if (pdir < 90)
                    dImg = 2;
                else if (pdir < 210)
                    dImg = 0;
                else if (pdir < 250)
                    dImg = 1;
                else
                    dImg = 2;
            }
        }
    }
}

if (state == 10)
{
    if (t-- <= 0)
    {
        t = 0;
        
        if (instance_exists(oPlayer) && instance_number(o38_Bullet10) < 4 && scrIRandomRange(0, 1) == 0 && x > (camera_get_view_x(view_get_camera(0)) + 192))
        {
            aImg = 1;
            sdir = point_direction(x, y, oPlayer.x, oPlayer.y);
            sdir = round(sdir / 20) * 20;
            state = 30;
        }
        else
        {
            if (pos == 0)
                pos = scrChoose(1, 2);
            else if (pos == 4)
                pos = scrChoose(2, 3);
            else
                pos += scrChoose(-1, 1);
            
            lspd = 0;
            lerper = 0;
            state = 20;
        }
    }
}
else if (state == 20)
{
    if (lerper <= 0.5)
        lspd += 0.0005;
    else
        lspd -= 0.0005;
    
    lspd = max(lspd, 0.001);
    lerper += lspd;
    xRel = lerp(xPos[ppos], xPos[pos], lerper);
    yRel = lerp(yPos[ppos], yPos[pos], lerper);
    
    if (lerper >= 1)
    {
        ppos = pos;
        t = scrChoose(1, 2, 3) * 20;
        state = 10;
    }
}
else if (state == 30)
{
    t++;
    
    if (t == 20 || t == 35)
    {
        if (verify(oPlayer))
        {
            with (o38_Mas)
                scrSfx(soundKlordShoot, 52);
            
            var xs = x;
            var ys = y;
            
            if (dImg == 0)
            {
                xs -= 16;
                ys += 16;
            }
            else if (dImg == 1)
            {
                xs -= 8;
                ys += 20;
            }
            else
            {
                xs -= 0;
                ys += 24;
            }
            
            var bul = instance_create(xs, ys, o38_Bullet10);
            bul.speed = 1.5;
            bul.direction = sdir;
            bul.depth = depth - 1;
        }
    }
    
    if (t >= 35)
        state++;
}
else if (state == 31)
{
    if (t++ >= 20)
    {
        aImg = 0;
        t = scrChoose(1, 2, 3) * 20;
        state = 10;
    }
}

if (state < 100)
    image_index = dImg + (aImg * 3);

if (state >= 10 && state < 100)
{
    if (life <= 10)
    {
        with (o38_Mas)
        {
            muteBGM();
            stateBGM = 2;
            scrSfx(soundKlordDie, 80);
        }
        
        tBGMTrig = 0;
        life = -1;
        damageValue = 0;
        t = 0;
        image_index = 6;
        depth = 250;
        
        with (o38_Bullet10)
            instance_destroy();
        
        with (o38_MissileB)
            instance_destroy();
        
        with (tank)
        {
            dead = true;
            t = -60;
            image_speed = 0;
            depth = 250;
            iBody = 2;
            
            with (wall)
                instance_destroy();
            
            with (spikes)
                instance_destroy();
        }
        
        state = 100;
    }
}
else if (state == 100)
{
    if (tBGMTrig != -1 && tBGMTrig++ >= 90)
    {
        scrBGM(bgm38_stingWin, false);
        tBGMTrig = -1;
    }
    
    if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 32))
    {
        with (tank)
            instance_destroy();
        
        with (o38_Mas)
        {
            gameMode = MODE_OVERWORLD;
            bossClear = true;
            state = 21;
        }
        
        with (o38_Ibell)
            instance_destroy();
        
        with (o38_Bossgate)
            state = 5;
        
        instance_destroy();
    }
}
