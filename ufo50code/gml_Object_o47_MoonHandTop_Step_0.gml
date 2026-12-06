event_inherited();

if (!verify(o47_Control))
    exit;

if (!verify(oPlayer))
    exit;

if (death > 0)
    exit;

if (!enterSound)
{
    with (o47_Control)
        scrSfx(soundMoonHandEnter, 55);
    
    repeat (8)
    {
        var _x = x + scrIRandomRange(-32, 32);
        var _y = y + scrIRandomRange(-8, 8);
        scr47Fx(_x, _y, s47_Smoke, scrChoose(0.1, 0.2), 1, 1, 0, scrRandom(360), scrChoose(1, 2), 0.025, -10);
    }
    
    enterSound = true;
}

if (hp < (hpdefault / 3))
    o47_Control.moonfaceindex = 11;

if (state == 0 || state == 2)
{
    xsp = 0;
    ysp = 0;
    ugrav = 0;
    time--;
    timerate = 25;
    yy += (((32 + (sin((time / timerate) * 2) * 16)) - yy) / 10);
    xx += ((260 - x) / 50);
    shottimer++;
    
    if (image_index == 2 && shottimer > 3)
        image_index = 3;
    
    if (shottimer > 50)
        image_index = 1;
    
    if (shottimer >= shotinterval)
    {
        if (statecount < 4)
        {
            with (o47_Control)
                scrSfx(soundMoonHandShoot, 60);
            
            image_index = 2;
            shake = 4;
            var shotx = x;
            var shoty = y + 24;
            var _fx = scrFX(s47_ExplosionSmall, 1, shotx, y + 8);
            _fx.depth = -100;
            var sa = point_direction(x, y, oPlayer.x, oPlayer.y);
            scr47EnemyBullet(shotx, shoty, sa, 2, 3, 3, -1);
            scr47EnemyBullet(shotx, shoty, sa + 25, 1.8, 3, 5, -1);
            scr47EnemyBullet(shotx, shoty, sa - 25, 1.8, 3, 5, -1);
            scr47EnemyBullet(shotx, shoty, sa + 40, 1.55, 3, 5, -1);
            scr47EnemyBullet(shotx, shoty, sa - 40, 1.55, 3, 5, -1);
            shottimer = 0;
        }
        
        statecount++;
        
        if (statecount > 5)
        {
            statecount = 0;
            shottimer = 0;
            xsp = 0;
            ysp = 0;
            ugrav = 0;
            image_index = 0;
            state++;
        }
    }
}
else if (state == 1)
{
    if (statecount < 60)
    {
        xx += ((room_width - 32 - xx) / 20);
        yy += ((40 - yy) / 20);
        
        if ((statecount + 1) >= 60)
        {
            xsp = -0.5;
            ysp = -2;
        }
    }
    else
    {
        ugrav = 0.1;
    }
    
    if (statecount > 30)
        image_index = 4;
    
    if (yy > 170)
    {
        with (o47_Control)
        {
            scrSfx(soundEnemyBounceHard, 80);
            screenshake = 10;
        }
        
        xsp = -1.75;
        ysp = -3.75;
        shake = 5;
    }
    
    if (xx < 10)
    {
        statecount = 0;
        shottimer = 0;
        xsp = 0;
        ysp = 0;
        ugrav = 0;
        image_index = 0;
        state++;
    }
    else
    {
        statecount++;
    }
}
else if (state == 3)
{
    ysp = 0;
    ugrav = 0;
    time--;
    
    if (statecount < 120)
    {
        yy += (((32 + (sin((time / timerate) * 2) * 16)) - yy) / 20);
        
        if (statecount < 80)
            xx += ((room_width - 48 - xx) / 20);
        else
            xx += ((room_width - 16 - xx) / 20);
        
        if ((statecount + 1) >= 120)
        {
            xsp = -7;
            shottimer = 4;
            image_index = 5;
        }
        else
        {
            image_index = 0;
        }
        
        statecount++;
    }
    else if (xx > 64)
    {
        shottimer += 1;
        
        if (shottimer > 8)
        {
            with (o47_Control)
                scrSfx(soundMoonHandSpawnEnemy, 60);
            
            shake = 5;
            
            with (instance_create(x, y, o47_Magnen))
            {
                repeat (2)
                {
                    var _x = x + scrIRandomRange(-32, 32);
                    var _y = y + scrIRandomRange(-8, 8);
                    scr47Fx(_x, _y, s47_Smoke, scrChoose(0.1, 0.2), 1, 1, 0, scrRandom(360), scrChoose(1, 2), 0.025, -10);
                }
                
                hp = 3;
                enemypoint = 0;
                sprite_index = s47_GabumonDamaged;
                direction = 90;
                speed = 1;
                alarm[2] = 600;
            }
            
            shottimer = 0;
        }
    }
    else
    {
        xsp *= 0.7;
        shottimer++;
        
        if (shottimer > 100)
            image_index = 0;
        
        if (shottimer > 120)
        {
            statecount = 0;
            shottimer = 0;
            xsp = 0;
            ysp = 0;
            ugrav = 0;
            state = 0;
        }
    }
}
