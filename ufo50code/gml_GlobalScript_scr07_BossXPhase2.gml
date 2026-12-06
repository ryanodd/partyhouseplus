function scr07_BossXPhase2()
{
    if (!verify(o07_Player))
        exit;
    
    var _boss = id;
    
    switch (state)
    {
        case -1:
            speed = 0;
            instance_activate_object(o07_eBossX_MeatWall);
            var _str1 = scrStringSplit("boss_final_phase_2", 42, 3);
            scrDrawTextBox(_str1[0], _str1[1], _str1[2]);
            state = 0;
            break;
        
        case 0:
        case -2:
            speed = 0;
            
            if (!instance_exists(oTextBox))
            {
                scr07_BGM(2);
                state = 1;
                moveCount = 30;
                o07__Game.bossActive = true;
            }
            
            break;
        
        case 1:
            sprite_index = s07_eBossXUnitRed_Walk;
            
            if (instance_exists(o07_Player))
            {
                if ((moveCount % 30) == 0)
                {
                    if (o07_Player.x < x)
                        faceLeft = true;
                    else
                        faceLeft = false;
                }
                
                if ((moveCount % 24) < 16 && abs(x - o07_Player.x) > 64)
                {
                    if (faceLeft)
                        hspd = -1;
                    else
                        hspd = 1;
                    
                    image_speed = 0.2;
                }
                else
                {
                    hspd = 0;
                    image_speed = 0;
                }
                
                if ((moveCount % 60) == 0 && moveCount >= 60)
                {
                    with (o07__Game)
                        scrSfx(soundEnemyShot, 40, false, false);
                    
                    var _y = y - (image_yscale * 12);
                    var _dir = point_direction(x, _y, o07_Player.x, o07_Player.y);
                    _dir = scrQuantize(_dir, 10);
                    scrCreateBullet(o07__EnemyShot, x, _y, _dir, 0, 0, 3);
                }
            }
            
            hspd = 0;
            
            if (moveCount == 15)
            {
                moveCurr = (moveCurr + 1) % ds_list_size(moveList);
                
                if (moveCurr == 0)
                    scrShuffle(moveList);
            }
            else if (moveCount < 15)
            {
                if (ds_list_find_value(moveList, moveCurr) == 0)
                    sprite_index = s07_eBossXUnitRed_Reach;
                else if (ds_list_find_value(moveList, moveCurr) == 1)
                    sprite_index = s07_eBossXUnitRed_T;
                
                hspd = 0;
            }
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                image_speed = 0;
                hspd = 0;
                var n = ds_list_find_value(moveList, moveCurr);
                
                switch (n)
                {
                    case 0:
                        sfxTrig = false;
                        state = 2;
                        moveCount = 0;
                        break;
                    
                    case 1:
                        with (o07__Game)
                            scrSfx(soundBossXArmExtend, 40, false, false);
                        
                        sfxTrig = false;
                        tentacleY = -1;
                        rightArmX = -1;
                        leftArmX = -1;
                        state = 3;
                        moveCount = 0;
                        break;
                    
                    case 2:
                        state = 4;
                        moveCount = 45;
                        break;
                    
                    case 4:
                        state = 5;
                        moveCount = hp div 50;
                        break;
                }
            }
            
            break;
        
        case 2:
            sprite_index = s07_eBossXUnitRed_Reach;
            
            if (!verify(wallPull) && !grabPlayer)
            {
                var _x = x + (16 * image_xscale);
                var _y = y - (10 * image_yscale);
                var _n = 0;
                
                repeat (moveCount * 0.5)
                {
                    wallPull = instance_place(_x, _y, o07_eBossX_MeatWall);
                    
                    if (!verify(wallPull))
                    {
                        _x += (16 * image_xscale);
                        _y += lengthdir_x(4, _n);
                        _n += 45;
                    }
                    else
                    {
                        with (o07__Game)
                            scrSfx(soundBossXGrab, 40);
                        
                        _x = x;
                        break;
                    }
                    
                    if (place_meeting(_x, _y, o07_Player))
                    {
                        if (o07_Player.state != -99)
                        {
                            with (o07__Game)
                                scrSfx(soundBossXGrab, 40);
                            
                            grabPlayer = true;
                        }
                        
                        break;
                    }
                }
                
                if (_x != x)
                {
                    grabHand = instance_create(_x, _y, o07_eBossX_TentacleArm);
                    grabHand.image_index = scrIRandom(5);
                }
            }
            else if (moveCount > 20)
            {
                if (verify(wallPull) && verify(grabHand))
                {
                    if (!sfxTrig)
                    {
                        with (o07__Game)
                            scrSfx(soundBossXPullWall, 40);
                        
                        sfxTrig = true;
                    }
                    
                    if (abs((wallPull.x + (wallPull.image_xscale * 8)) - x) > 108 && (moveCount % 8) == 0)
                    {
                        if (image_xscale == -1)
                            scr07_BossXRoom().shift_wall(0, "in");
                        else
                            scr07_BossXRoom().shift_wall(1, "in");
                    }
                    
                    with (grabHand)
                        x = lerp(_boss.wallPull.x, _boss.wallPull.x + (_boss.wallPull.image_xscale * 16), _boss.faceLeft);
                    
                    with (o07_eBossX_TentacleArm)
                    {
                        if (abs(x - _boss.x) > abs(_boss.grabHand.x - _boss.x))
                            instance_destroy();
                    }
                }
                else if (grabPlayer && verify(grabHand))
                {
                    with (grabHand)
                        x = (approach(x, _boss.x + (_boss.image_xscale * 16), 4) div 4) * 4;
                    
                    with (o07_eBossX_TentacleArm)
                    {
                        if (abs(x - _boss.x) > abs(_boss.grabHand.x - _boss.x))
                            instance_destroy();
                    }
                    
                    if (verify(grabHand))
                    {
                        with (o07_Player)
                        {
                            x = _boss.grabHand.x;
                            y = _boss.grabHand.y;
                            hspd = 0;
                            vspd = 0;
                            sprite_index = s07_pDead;
                            tumbled = true;
                        }
                    }
                }
            }
            
            if (moveCount < 100)
            {
                moveCount++;
            }
            else
            {
                state = 1;
                moveCount = 100;
                wallPull = -4;
                grabPlayer = false;
                grabHand = -4;
                
                with (o07_eBossX_TentacleArm)
                    instance_destroy();
            }
            
            break;
        
        case 3:
            sprite_index = s07_eBossXUnitRed_T;
            scr07_BossXRoom().stop();
            var _zap = false;
            
            if (tentacleY == -1)
            {
                var _x = x + 8;
                
                repeat (floor(moveCount * 0.5))
                {
                    if (!place_meeting(_x, y, o07_eBossX_MeatWall))
                    {
                        _x += 16;
                    }
                    else
                    {
                        rightArmX = _x + 16;
                        _x = x;
                        break;
                    }
                }
                
                if (_x != x && floor(moveCount * 0.5) != floor((moveCount - 1) * 0.5))
                {
                    var reachArm = instance_create(_x, y - (6 * image_yscale), o07_eBossX_TentacleArm);
                    reachArm.image_index = scrIRandom(5);
                }
                
                _x = x - 8;
                
                repeat (floor(moveCount * 0.5))
                {
                    if (!place_meeting(_x, y, o07_eBossX_MeatWall))
                    {
                        _x -= 16;
                    }
                    else
                    {
                        leftArmX = _x - 16;
                        _x = x;
                        break;
                    }
                }
                
                if (_x != x && floor(moveCount * 0.5) != floor((moveCount - 1) * 0.5))
                {
                    var reachArm = instance_create(_x, y - (6 * image_yscale), o07_eBossX_TentacleArm);
                    reachArm.image_index = scrIRandom(5);
                }
                
                if (rightArmX != -1 && leftArmX != -1)
                {
                    if (!flip)
                        tentacleY = clamp(o07_Player.y, o07__Game.areaY + 64, y - 64);
                    else
                        tentacleY = clamp(o07_Player.y, y + 64, (o07__Game.areaY + o07__Game.areaHeight) - 64);
                    
                    reachTime = moveCount + 10;
                }
            }
            else if (tentacleY > -1 && moveCount > reachTime)
            {
                var _w1 = false;
                var _w2 = false;
                var _x = (leftArmX div 8) * 8;
                
                repeat (floor((moveCount - reachTime) * 0.5))
                {
                    if (_x <= (x - 16))
                    {
                        _x += 16;
                    }
                    else
                    {
                        _w1 = true;
                        _x = x;
                        break;
                    }
                }
                
                if (floor(moveCount * 0.5) != floor((moveCount - 1) * 0.5) && !_w1)
                {
                    var reachArm = instance_create(_x, tentacleY, o07_eBossX_TentacleArm);
                    reachArm.image_index = scrIRandom(5);
                }
                
                _x = (rightArmX div 8) * 8;
                
                repeat (floor((moveCount - reachTime) * 0.5))
                {
                    if (_x >= (x + 16))
                    {
                        _x -= 16;
                    }
                    else
                    {
                        _w2 = true;
                        _x = x;
                        break;
                    }
                }
                
                if (floor(moveCount * 0.5) != floor((moveCount - 1) * 0.5) && !_w2)
                {
                    var reachArm = instance_create(_x, tentacleY, o07_eBossX_TentacleArm);
                    reachArm.image_index = scrIRandom(5);
                }
                
                if (_w1 && _w2)
                {
                    tentacleY = -2;
                    reachTime = moveCount;
                }
            }
            else if (tentacleY == -2)
            {
                with (o07_eBossX_TentacleArm)
                {
                    if (y == (_boss.y - (6 * _boss.image_yscale)))
                    {
                        if (abs(x - _boss.x) >= ((((_boss.moveCount - _boss.reachTime) % 64) * 5) - 32) && abs(x - _boss.x) <= (((_boss.moveCount - _boss.reachTime) % 64) * 5))
                        {
                            electric = true;
                            _zap = true;
                        }
                        else
                        {
                            electric = false;
                        }
                    }
                    else if (abs(x - _boss.x) <= (300 - (((_boss.moveCount - _boss.reachTime) % 64) * 5)) && abs(x - _boss.x) >= (276 - (((_boss.moveCount - _boss.reachTime) % 64) * 5)))
                    {
                        electric = true;
                        _zap = true;
                    }
                    else
                    {
                        electric = false;
                    }
                }
            }
            
            if (_zap && !sfxTrig)
            {
                with (o07__Game)
                    scrSfx(soundEnemyZap, 50, false, false);
                
                sfxTrig = true;
            }
            
            moveCount++;
            
            if (moveCount > 300 && (!_zap || moveCount > 600))
            {
                state = 1;
                moveCount = 100;
                tentacleY = -1;
                rightArmX = -1;
                leftArmX = -1;
                
                with (o07_eBossX_TentacleArm)
                    instance_destroy();
            }
            
            break;
        
        case 4:
            sprite_index = s07_eBossXUnitRed_Walk;
            image_speed = 0.5;
            
            if ((moveCount % 20) == 0)
            {
                with (o07__Game)
                    scrSfx(soundEnemySlowshot, 40);
                
                faceLeft = !faceLeft;
                var i = 22.5 * ((moveCount % 40) == 0);
                
                while (i <= 180)
                {
                    with (scrCreateBullet(o07__EnemyShot, x, y + (image_yscale * 6), i + (180 * flip), 0, 0, 1.5))
                        sprite_index = s07_eShotSlow;
                    
                    i += 45;
                }
            }
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                state = 1;
                moveCount = 100;
                image_speed = 0;
            }
            
            break;
        
        case 5:
            sprite_index = s07_eBossXUnitRed_Crouch;
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                state = 6;
                flip = !flip;
                moveCount = 20;
                
                if (flip)
                    vspd = 16;
                else
                    vspd = -16;
                
                if (hp < (maxHP * 0.5))
                {
                    if (x < (camera_get_view_x(view_get_camera(0)) + 192))
                        hspd = 3;
                    else
                        hspd = -3;
                }
                
                sprite_index = s07_eBossXUnitRed_Jump;
                hspd = 0;
            }
            
            break;
        
        case 6:
            if (!place_meeting(x, y + image_yscale, obj_floor))
            {
                sprite_index = s07_eBossXUnitRed_Walk;
            }
            else if (sprite_index != s07_eBossXUnitRed_Crouch)
            {
                with (o07__Game)
                    scrSfx(soundBossXShockwave, 50);
                
                with (scrCreateBullet(o07__EnemyShot, x - 32, y + (image_yscale * 6), 180, 0, 0, 6))
                {
                    sprite_index = s07_eBossFlipWave;
                    image_xscale = -1;
                }
                
                with (scrCreateBullet(o07__EnemyShot, x + 32, y + (image_yscale * 6), 0, 0, 0, 6))
                    sprite_index = s07_eBossFlipWave;
                
                sprite_index = s07_eBossXUnitRed_Crouch;
                ystart = y;
            }
            
            hspd = 0;
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                state = 1;
                moveCount = max(hp div 50, 20);
                
                if (o07_Player.x < x)
                    faceLeft = true;
                else
                    faceLeft = false;
            }
            
            break;
        
        case 9:
            sprite_index = s07_eBossXUnitRed_Reach;
            image_index = 0;
            image_speed = 0;
            
            with (o07_eBossX_TentacleArm)
                instance_destroy();
            
            if (grabPlayer)
            {
                with (o07_Player)
                {
                    x = _boss.x + (_boss.image_xscale * 24);
                    y = _boss.y - (_boss.image_yscale * 8);
                    hspd = 0;
                    vspd = 0;
                    sprite_index = s07_pDead;
                    tumbled = true;
                }
            }
            
            if (moveCount == 20)
            {
                with (o07__Game)
                {
                    mute(soundBossXGrab);
                    scrSfx(soundBossXThrow, 38);
                }
                
                faceLeft = !faceLeft;
                grabPlayer = false;
                image_xscale *= -1;
                
                with (o07_Player)
                {
                    x = _boss.x + (_boss.image_xscale * 24);
                    y = _boss.y - (_boss.image_yscale * 8);
                    hspd = _boss.image_xscale * 8;
                    vspd = 0;
                    sprite_index = s07_pDead;
                    tumbled = true;
                }
            }
            
            hspd = 0;
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                state = 1;
                moveCount = ceil(hp / 50);
            }
            
            break;
        
        case -99:
            hspd = 0;
            speed = 0;
            invincibility = 9999;
            sprite_index = s07_eBossXUnitRed_Crouch;
            
            with (o07_eBossX_TentacleArm)
                instance_destroy();
            
            if (moveCount == 150)
            {
                with (o07__Game)
                    scrSfx(soundBossXTransform, 80);
            }
            
            if (moveCount > 0)
                moveCount--;
            else
                instance_destroy();
            
            break;
    }
}
