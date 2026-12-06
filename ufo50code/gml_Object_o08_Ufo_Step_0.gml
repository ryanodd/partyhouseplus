if (state == 0 || state == 11)
{
    scrGetInput(0);
    
    if (xDly > -1)
    {
        if (xDly < 4)
            xDly++;
        else
            xDly = -1;
    }
    else if (holdRight)
    {
        face = 1;
        tiltX = 1;
        
        if (!fire2)
            dirAim = 180;
        
        xSpeed += acc;
    }
    else if (holdLeft)
    {
        face = -1;
        tiltX = -1;
        
        if (!fire2)
            dirAim = 0;
        
        xSpeed -= acc;
    }
    else
    {
        tiltX = 0;
        
        if (abs(xSpeed) > 0.1)
            xSpeed *= 0.9;
        else
            xSpeed = 0;
    }
    
    if (holdDown)
    {
        tiltY = 1;
        
        if (tiltX == 0 && !fire2)
            dirAim = 90;
        
        ySpeed += acc;
    }
    else if (holdUp)
    {
        tiltY = -1;
        
        if (tiltX == 0 && !fire2)
            dirAim = 270;
        
        ySpeed -= acc;
    }
    else
    {
        tiltY = 0;
        
        if (abs(ySpeed) > 0.1)
            ySpeed *= 0.9;
        else
            ySpeed = 0;
    }
    
    xSpeed = clamp(xSpeed, -speedMax, speedMax);
    ySpeed = clamp(ySpeed, -speedMax, speedMax);
    scrMovX(xSpeed);
    scrMovY(ySpeed);
    xx = clamp(xx, 12, room_width - 12);
    x = clamp(x, 12, room_width - 12);
    yy = clamp(yy, 12, room_height - 12);
    y = clamp(y, 12, room_height - 12);
    xOff = x - xRel;
    yOff = y - yRel;
}

if (state == 0)
{
    if (tFire > 0)
        tFire--;
    
    if (tFireB > 0)
        tFireB--;
    
    if (global.cheatID == 0)
    {
        if (fire2)
        {
            if (tFireB == 0)
            {
                with (o08_Mas)
                    scrSfx(soundPlayerShotBeam, 30);
                
                tFireB = fireRateB;
                xBeam = lengthdir_x(18, dirAim);
                yBeam = lengthdir_y(18, dirAim);
                var beam = instance_create(x + xBeam, y + yBeam, o08_UfoBeam);
                beam.direction = dirAim;
                var fx = instance_create(xRel + xBeam, yRel + yBeam, oFx2);
                fx.sprite_index = sWCircle;
                fx.image_index = 2;
                fx.depth = -2;
            }
        }
        else if (fire1)
        {
            if (tFire == 0)
            {
                tFire = fireRate;
                burstCount++;
                
                if (burstCount < 4)
                {
                    with (o08_Mas)
                        scrSfx(soundPlayerShotPellet, 30);
                    
                    var bul = instance_create(x, y - 8, o08_UfoShot);
                }
                else
                {
                    burstCount = 0;
                }
            }
        }
    }
    else if (global.cheatID == 1)
    {
        if (fire2)
        {
            if (tFireB == 0)
            {
                xBeam = lengthdir_x(18, dirAim);
                yBeam = lengthdir_y(18, dirAim);
            }
        }
    }
    
    if (invincible > 0)
        invincible--;
    
    if (!godmode && invincible == 0)
    {
        var _die = false;
        
        if (place_meeting(x, y, oEnemy))
        {
            var ccount = instance_number(oEnemy);
            var ccollision = array_create(ccount);
            
            for (var i = 0; i < ccount; i++)
                ccollision[i] = instance_find(oEnemy, i);
            
            for (var i = 0; i < ccount; i++)
            {
                if (place_meeting(x, y, ccollision[i]))
                {
                    if (ccollision[i].z == 0)
                    {
                        _die = true;
                        break;
                    }
                }
            }
        }
        
        var ebul = instance_place(x, y, oHarm);
        
        if (verify(ebul))
        {
            with (ebul)
                instance_destroy();
            
            _die = true;
        }
        
        if (_die)
        {
            with (o08_Mas)
                scrSfx(soundPlayerDie, 80);
            
            life--;
            scrFX(sFX_ExplosionBig, 1/3, xRel, yRel);
            
            repeat (5)
            {
                var _sdir = scrIRandomRange(30, 150);
                var _x = xRel + lengthdir_x(12, _sdir);
                var _y = yRel + lengthdir_y(12, _sdir);
                var _shrap = instance_create(_x, _y, o08_Shrapnel);
                _shrap.speed = scrChoose(1.5, 2, 2.5, 3);
                _shrap.direction = _sdir;
                _shrap.ygrav = 0.1;
                _shrap.depth = -1;
            }
            
            if (life > 0)
            {
                xSpeed = 0;
                ySpeed = 0;
                state = 10;
            }
            else
            {
                muteBGM();
                
                with (o08_Mas)
                {
                    scr08_setDisplay(DISPLAY_NOISE);
                    t = 0;
                    state = GAMESTATE_DEAD;
                }
                
                state = 50;
            }
        }
    }
    
    if ((++tThrust % 10) == 0)
    {
        var thruster = instance_create(x, y + 8, o08_Thruster);
        
        if (global.gv08_stage == 2)
            thruster.sprite_index = s08_ThrusterB;
    }
    
    if (spriteFree)
    {
        if (fire2)
        {
            if (dirAim == 0)
                image_index = 3;
            else if (dirAim == 90)
                image_index = 7;
            else if (dirAim == 180)
                image_index = 5;
            else
                image_index = 1;
        }
        else
        {
            var _imgX = tiltX + 1;
            
            if (tiltY == -1)
                image_index = _imgX + 6;
            else if (tiltY == 0)
                image_index = _imgX + 3;
            else
                image_index = _imgX;
        }
    }
}
else if (state == 10)
{
    if ((++tDeath % 30) == 0)
    {
        ySpawn = 64;
        state = 11;
    }
}
else if (state == 11)
{
    if (ySpawn-- == 0)
    {
        invincible = 60;
        state = 0;
    }
}
