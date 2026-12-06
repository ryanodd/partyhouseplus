if (state < 90 && !(instance_exists(wheel[0]) && instance_exists(wheel[1])))
    exit;

if (!berserk)
{
    if (life <= 30)
        berserk = true;
}

if (state < 90)
{
    if (life <= 10)
    {
        with (o16_Mas)
        {
            bgmCurr = 9;
            muteBGM();
            scrSfx(soundBossDie, 80);
        }
        
        vulnerable = false;
        stateTurret = 9;
        move = false;
        t = 0;
        
        with (o16_eBigTankWheel)
            image_speed = 0;
        
        with (o16_Bullet01)
            instance_destroy();
        
        with (o16_Bullet03)
            instance_destroy();
        
        state = 90;
    }
}

if (state == 0)
{
    var p = collision_rectangle(1152, 1344, 1536, 1568, oPlayer, 0, 1);
    
    if (instance_exists(p))
    {
        if (p.x <= 1408)
        {
            with (o16_Mas)
                scrSfx(soundBigTankAppear, 80);
            
            xFade = x;
            yFade = y;
            
            for (var i = 0; i < 2; i++)
                wheel[i].y -= 64;
            
            var wall = instance_create(1424, 1472, oBlockSq);
            wall.visible = false;
            wall = instance_create(1424, 1488, oBlockSq);
            wall.visible = false;
            state++;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 180)
    {
        with (o16_Mas)
        {
            bgmCurr = 5;
            scrBGM(bgm16_boss);
            mute(soundBigTankAppear);
        }
        
        t = 0;
        
        for (var i = 0; i < 2; i++)
            wheel[i].y += 64;
        
        stateTurret = 0;
        state = 10;
    }
}

if (state == 10)
{
    t++;
    
    if (berserk)
        t++;
    
    xBase = (wheel[0].x + wheel[1].x) * 0.5;
    yBase = (wheel[0].y + wheel[1].y) * 0.5;
    dir = point_direction(xBase, yBase, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
    dir = scrQuantize(dir, 45);
    dir = scrWrap(dir, 360);
    
    if ((t % 2) == 0 || berserk)
    {
        if (spread > 0)
        {
            spread--;
            
            for (var i = 0; i < 2; i++)
            {
                wheel[i].x -= lengthdir_x(1, (dir - 90) + (180 * i));
                wheel[i].y -= lengthdir_y(1, (dir - 90) + (180 * i));
            }
        }
    }
    
    if (t >= 60)
    {
        t = 0;
        state = scrChoose(20, 30, 40, 40);
        
        if (state == 20)
        {
            if (pos == 1)
                face = scrChoose(-1, 1);
            else if (pos == 0)
                face = 1;
            else
                face = -1;
            
            pos += face;
            spd = 1;
            tstop = 15;
            tstop = -1;
            
            for (var i = 0; i < 2; i++)
            {
                var _dir = dir - (face * 90);
                _dir = scrWrap(_dir, 360);
                wheel[i].dir = _dir;
                wheel[i].image_index += face;
                wheel[i].image_speed = 0.2 * face;
            }
            
            move = true;
        }
        else if (state == 30)
        {
            with (o16_Mas)
                scrSfx(soundBigTankSkid, 55);
            
            face = scrChoose(-1, 1);
            spd = 2;
            var circ = scrChoose(1, 2, 3, 4);
            tstop = (64 * circ) - 1;
            
            for (var i = 0; i < 2; i++)
            {
                var _dir = dir - (face * 90);
                _dir = scrWrap(_dir, 360);
                wheel[i].dir = _dir;
                wheel[i].image_speed = (1/3) * face;
            }
        }
        else if (state == 40)
        {
            xShot = xBase + lengthdir_x(64, dir);
            yShot = yBase + lengthdir_y(64, dir);
            xShot = round(xShot / 8) * 8;
            yShot = round(yShot / 8) * 8;
        }
    }
}
else if (state == 30)
{
    t++;
    
    if ((t % 2) == 0)
    {
        if (spread < 8)
        {
            spread++;
            
            for (var i = 0; i < 2; i++)
            {
                var _dirWheel = scrWrap((dir - 90) + (180 * i), 360);
                wheel[i].x += lengthdir_x(1, _dirWheel);
                wheel[i].y += lengthdir_y(1, _dirWheel);
            }
        }
    }
    
    if (t >= 40)
    {
        t = 0;
        move = true;
        state = 60;
    }
}
else if (state == 40)
{
    t++;
    
    if (spread > 0 && (t % 4) == 0)
    {
        spread--;
        
        for (var i = 0; i < 2; i++)
        {
            wheel[i].x += lengthdir_x(1, dir + 90 + (180 * i));
            wheel[i].y += lengthdir_y(1, dir + 90 + (180 * i));
        }
    }
    
    if (t >= 60)
    {
        with (o16_Mas)
            scrSfx(soundBigTankShot, 55);
        
        t = 20;
        spread = 3;
        
        for (var i = 0; i < 2; i++)
        {
            wheel[i].x += lengthdir_x(3, (dir - 90) + (180 * i));
            wheel[i].y += lengthdir_y(3, (dir - 90) + (180 * i));
        }
        
        var b = instance_create(xShot, yShot, o16_Bullet01);
        b.sprite_index = s16_Bullet07;
        b.rot = dir;
        b.direction = dir;
        b.speed = 4;
        step++;
        
        if (scrIRandomRange(0, 1) == 0 || step >= 3)
        {
            t = 0;
            step = 0;
            state++;
        }
    }
}
else if (state == 41)
{
    t++;
    
    if (spread > 0 && (t % 4) == 0)
    {
        spread--;
        
        for (var i = 0; i < 2; i++)
        {
            wheel[i].x += lengthdir_x(1, dir + 90 + (180 * i));
            wheel[i].y += lengthdir_y(1, dir + 90 + (180 * i));
        }
    }
    
    if (t >= 0)
    {
        t = 0;
        state = 10;
    }
}

if (move)
{
    for (var i = 0; i < 2; i++)
    {
        with (wheel[i])
        {
            var xm = 0;
            var ym = 0;
            
            if (dir == 45 || dir == 0 || dir == 315)
                xm = other.spd;
            else if (dir == 225 || dir == 180 || dir == 135)
                xm = -other.spd;
            
            if (dir == 315 || dir == 270 || dir == 225)
                ym = other.spd;
            else if (dir == 135 || dir == 90 || dir == 45)
                ym = -other.spd;
            
            x += xm;
            y += ym;
            
            if ((x % 4) == 0 && (y % 4) == 0)
            {
                if ((dir % 90) == 0)
                {
                    if (place_meeting(x + xm, y + ym, oBlockD1))
                    {
                        if (dir == 0)
                            dir = 45;
                        else
                            dir = 225;
                    }
                    else if (place_meeting(x + xm, y + ym, oBlockD2))
                    {
                        if (dir == 180)
                            dir = 135;
                        else
                            dir = 315;
                    }
                    else if (place_meeting(x + xm, y + ym, oBlockD3))
                    {
                        if (dir == 90)
                            dir = 45;
                        else
                            dir = 225;
                    }
                    else if (place_meeting(x + xm, y + ym, oBlockD4))
                    {
                        if (dir == 0)
                            dir = 315;
                        else
                            dir = 135;
                    }
                }
                else if (place_meeting(x + (4 * sign(xm)), y + (4 * sign(ym)), oBlockSq))
                {
                    dir += (45 * other.face);
                    dir = scrWrap(dir, 360);
                    xx = x;
                    yy = y;
                }
            }
        }
    }
    
    if (tstop != -1)
    {
        if (t++ >= tstop)
        {
            t = 0;
            tstop = -1;
            move = false;
            
            for (var i = 0; i < 2; i++)
            {
                wheel[i].image_speed = 0;
                wheel[i].image_index = floor(wheel[i].image_index);
            }
            
            state = 10;
        }
    }
}

if (state == 20)
{
    if (((wheel[0].x - 8) % 16) == 8 || ((wheel[0].y - 8) % 16) == 8)
    {
        if (scrIRandomRange(0, 3) != 0)
        {
            if (pos == 0)
                face = 1;
            else if (pos == 2)
                face = -1;
            
            pos += face;
            spd = 1;
            tstop = 15;
            tstop = -1;
            
            for (var i = 0; i < 2; i++)
            {
                var _dir = dir - (face * 90);
                _dir = scrWrap(_dir, 360);
                wheel[i].dir = _dir;
                wheel[i].image_speed = 0.2 * face;
            }
        }
        else
        {
            for (var i = 0; i < 2; i++)
            {
                wheel[i].image_speed = 0;
                wheel[i].image_index = floor(wheel[i].image_index);
            }
            
            move = false;
            state = 10;
        }
    }
}

event_user(EVENT_UPDATE);

if (stateTurret == 0)
{
    if (tTurret-- <= 0)
    {
        if (instance_exists(oPlayer) && instance_number(o16_Bullet03) < 4)
        {
            tTurret = 0;
            nTurret = scrChoose(0, 1);
            stateTurret++;
        }
        else
        {
            tTurret = 60;
        }
    }
}
else if (stateTurret == 1)
{
    if (tTurret++ >= 40)
    {
        if (instance_exists(oPlayer))
        {
            if (!berserk)
                tTurret = scrChoose(0, 1, 2, 3, 4) * 60;
            else
                tTurret = scrChoose(0, 1, 2) * 60;
            
            var bDir = point_direction(xTurret[nTurret], yTurret[nTurret], oPlayer.x, oPlayer.y);
            bDir = round(bDir / 20) * 20;
            var b = instance_create(xTurret[nTurret], yTurret[nTurret], o16_Bullet03);
            b.direction = bDir;
            b.speed = 0.75;
            stateTurret = 0;
        }
        else
        {
            stateTurret = 9;
        }
    }
}

if (!berserk)
{
    if (tImg++ >= 10)
    {
        tImg = 0;
        
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
    }
}
else if (tImg++ >= 6)
{
    tImg = 0;
    
    if (image_index == 2)
        image_index = 3;
    else
        image_index = 2;
}

if (state == 90)
{
    t++;
    
    if ((t % 20) == 0)
    {
        var xfx = round((x + 8 + scrIRandomRange(-24, 24)) / 16) * 16;
        var yfx = round((y + 8 + scrIRandomRange(-24, 24)) / 16) * 16;
        var fx = scrFX(s16_FxExplosion, 1/3, xfx, yfx);
        fx.depth = depth - 1;
    }
    
    if (!instance_exists(o16_TankMove))
        exit;
    
    if (t >= 180)
    {
        with (o16_eBigTankWheel)
            instance_destroy();
        
        with (o16_Mas)
        {
            finalCoffee = instance_create(1328, 1440, o16_Coffee);
            t = 0;
            state = 200;
        }
        
        instance_destroy();
    }
}
