var _xview = camera_get_view_x(view_get_camera(0));

if (state == 10)
{
    tAnim = ++tAnim % 20;
    
    if (tAnim == 0)
    {
        if (image_index == IMAGE_IDLE)
            image_index++;
        else
            image_index--;
    }
    
    t++;
    
    if ((t == 30 && scrIRandomRange(0, 4) == 0) || (t == 60 && scrIRandomRange(0, 3) == 0) || (t == 90 && scrIRandomRange(0, 1) == 0) || t >= 120)
    {
        t = 0;
        tAnim = 0;
        var _atk = atkPre;
        
        while (_atk == atkPre)
            _atk = scrChoose(20, 30, 40, 50);
        
        atkPre = _atk;
        state = _atk;
        
        if (state == 20)
        {
            tSet = 3;
            var fx = instance_create(x, y, o31_FxCharge);
            fx.depth = depth - 5;
            image_index = IMAGE_CHAIN_SHOT;
        }
        else if (state == 30)
        {
            face = scrChoose(-1, 1);
            image_index = IMAGE_BAT_SPAWN;
        }
        else if (state == 40)
        {
            while (xPos == xPosPre)
                xPos = scrIRandom(3);
            
            if (xPos > xPosPre)
                face = 1;
            else
                face = -1;
            
            image_index = IMAGE_SLIDE_ATTACK;
        }
        else if (state == 50)
        {
            with (o31_Mas)
                scrSfx(soundElfazarSplit, 50, false, false);
            
            face = scrChoose(-1, 1);
            xPhantom = x;
            y = 56;
            image_index = IMAGE_REAL_SLIDE;
        }
    }
}
else if (state == 20)
{
    if (t++ == 35)
    {
        t = 0;
        
        with (o31_FxCharge)
            instance_destroy();
        
        state++;
    }
}
else if (state == 21)
{
    if (t-- <= 0)
    {
        if (step++ <= 16)
        {
            t = floor(tSet);
            tSet += 0.5;
            var p = scr31_pFind(x, y, 0);
            
            if (p != -1)
            {
                with (o31_Mas)
                    scrSfx(soundElfazarChaingun, 50);
                
                var _dir = point_direction(x, y, p.x, p.y - 8) + scrIRandomRange(-t, t);
                _dir = scrQuantize(_dir, 15);
                var b = instance_create(x, y, o31_eBullet2);
                b.direction = _dir;
                b.speed = 3;
            }
        }
        else
        {
            t = 0;
            step = 0;
            image_index = IMAGE_IDLE;
            state = 10;
        }
    }
}
else if (state == 30)
{
    t = ++t % 10;
    
    if (t == 0)
    {
        if (step == 0)
        {
            with (o31_Mas)
                scrSfx(soundElfazarSpawnBats, 50, false, false);
        }
        
        var bat = instance_create(x + (16 * face), y - 16, o31_eBat);
        bat.dir = scrIRandomRange(3, 15) * 10;
        bat.t = scrChoose(8, 12, 16);
        bat.dropRate = 0;
        
        if (step++ == 6)
        {
            step = 0;
            face = 1;
            image_index = IMAGE_IDLE;
            state = 10;
        }
    }
}
else if (state == 40)
{
    if (t == 0)
    {
        with (o31_Mas)
            scrSfx(soundElfazarSlideShot, 50, false, false);
    }
    
    t++;
    
    if (t == 15)
        image_index++;
    
    var bdir = 270 - ((t - 10) * (8 * face)) - (20 * face);
    var xb = x + lengthdir_x(32, bdir);
    var yb = (y - 24) + lengthdir_y(32, bdir);
    var b = instance_create(xb, yb, o31_eBullet1);
    b.direction = bdir;
    b.speed = 1.3;
    b.sprite_index = s31_eBulletStar;
    b.image_speed = 1/3;
    b.depth = depth - 10;
    x = scr31_Ease(t, _xview + xs[xPosPre], xs[xPos] - xs[xPosPre], 20);
    
    if (t >= 20)
    {
        t = 0;
        state++;
    }
}
else if (state == 41)
{
    if (t++ == 20)
    {
        t = 0;
        face = 1;
        x = _xview + xs[xPos];
        xPosPre = xPos;
        image_index = IMAGE_IDLE;
        state = 10;
    }
}
else if (state == 50)
{
    t++;
    tAnim = ++tAnim % 20;
    
    if (tAnim == 0)
    {
        if (image_index == IMAGE_REAL_SLIDE)
            image_index++;
        else
            image_index--;
    }
    
    if (t <= 20)
    {
        if (face == -1)
        {
            x = scr31_Ease(t, _xview + xs[xPosPre], xs[4] - xs[xPosPre], 20);
            xPhantom = scr31_Ease(t, _xview + xs[xPosPre], xs[0] - xs[xPosPre], 20);
        }
        else
        {
            x = scr31_Ease(t, _xview + xs[xPosPre], xs[0] - xs[xPosPre], 20);
            xPhantom = scr31_Ease(t, _xview + xs[xPosPre], xs[4] - xs[xPosPre], 20);
        }
    }
    
    if (t >= 60)
    {
        with (o31_Mas)
            scrSfx(soundElfazarIllusionShot, 50, false, false);
        
        t = 0;
        tAnim = 0;
        image_index = IMAGE_REAL_SHOOT;
        
        while (xPos == xPosPre)
            xPos = scrIRandomRange(1, 3);
        
        for (var i = -1; i < 2; i++)
        {
            for (var j = 0; j < 2; j++)
            {
                var b = instance_create(x + (8 * face), y + 8, o31_eBullet6);
                b.direction = 270 + (45 * face) + (20 * i);
                b.speed -= j * 0.25;
                b = instance_create(xPhantom - (8 * face), y + 8, o31_eBullet6);
                b.direction = (270 - (45 * face)) + (20 * i);
                b.speed -= j * 0.25;
            }
        }
        
        state++;
    }
}
else if (state == 51)
{
    t++;
    
    if (t == 40)
        image_index = IMAGE_REAL_SLIDE;
    
    if (t >= 40)
    {
        tAnim = ++tAnim % 20;
        
        if (tAnim == 0)
        {
            if (image_index == IMAGE_REAL_SLIDE)
                image_index++;
            else
                image_index--;
        }
        
        if (face == -1)
        {
            x = scr31_Ease(t - 40, _xview + xs[4], xs[xPos] - xs[4], 20);
            xPhantom = scr31_Ease(t - 40, _xview + xs[0], xs[xPos] - xs[0], 20);
        }
        else
        {
            x = scr31_Ease(t - 40, _xview + xs[0], xs[xPos] - xs[0], 20);
            xPhantom = scr31_Ease(t - 40, _xview + xs[4], xs[xPos] - xs[4], 20);
        }
    }
    
    if (t >= 60)
    {
        t = 0;
        tAnim = 0;
        image_index = IMAGE_IDLE;
        face = 1;
        x = _xview + xs[xPos];
        xPosPre = xPos;
        y = 64;
        state = 10;
    }
}
