function scr07_BossXPhase3()
{
    var _xprev = x;
    var _yprev = y;
    var _clamp_left = scr07_BossXRoom().leftLimit + 128;
    var _clamp_right = scr07_BossXRoom().rightLimit - 128;
    
    switch (state)
    {
        case -1:
            speed = 0;
            instance_activate_object(o07_eBossX_MeatWall);
            var _str1 = scrStringSplit("boss_final_phase_3", 42, 3);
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
            if (scr07_BossXRoom().growing)
                exit;
            
            if (moveCount <= 300 && moveCount >= 100 && (moveCount-- % 8) == 0 && !place_meeting(x - (image_xscale * 8), y, obj_floor) && (x != _clamp_left && x != _clamp_right))
                x = clamp(x - (image_xscale * 8), _clamp_left, _clamp_right);
            else if (moveCount > 300 || moveCount < 100)
                moveCount--;
            
            if (hp < (maxHP * 0.5) && (moveCount % 150) == 0)
            {
                for (var i = o07__Game.areaY; i < (o07__Game.areaY + o07__Game.areaHeight); i += 32)
                {
                    with (instance_create(o07_Player.x - 8, i, o07_eElecGen))
                    {
                        image_angle = 270;
                        alarm[0] = 40;
                    }
                }
            }
            
            if (moveCount <= 0)
            {
                moveCurr = (moveCurr + 1) % ds_list_size(moveList);
                
                switch (ds_list_find_value(moveList, moveCurr))
                {
                    case 0:
                        state = 2;
                        moveCount = 100;
                        break;
                    
                    case 1:
                        state = 3;
                        moveCount = 0;
                        sfxTrig = false;
                        break;
                    
                    case 2:
                        state = 4;
                        moveCount = 0;
                        break;
                    
                    case 3:
                        var _freeBallz = 0;
                        
                        with (o07_eBossX_Phase3_Ball)
                        {
                            if (state == 1)
                                _freeBallz++;
                        }
                        
                        if (_freeBallz > 4)
                        {
                            with (o07_eBossX_Phase3_Ball)
                            {
                                if (state == 1)
                                {
                                    var _angle = scrRandom(360);
                                    
                                    for (var a = 0; a < 4; a += 1)
                                    {
                                        with (scrCreateBullet(o07__EnemyShot, x, y, (a * 90) + _angle, -1, -1, 2))
                                            sprite_index = s07_eShotSmall;
                                    }
                                    
                                    instance_destroy();
                                    break;
                                }
                            }
                        }
                        
                        with (o07_eBossX_Phase3_Ball)
                        {
                            if (state == 0)
                            {
                                if (scrChoose(false, true))
                                {
                                    hp = maxHP;
                                    hspd = 0;
                                    vspd = 0;
                                    state = 1;
                                    break;
                                }
                            }
                        }
                        
                        moveCount = 100;
                        break;
                }
                
                with (o07_eElecGen)
                    instance_destroy();
            }
            
            break;
        
        case 2:
            if (moveCount > 60)
                moveCount--;
            else if ((moveCount-- % 2) == 0 && !place_meeting(x + (image_xscale * 8), y, obj_floor) && x != _clamp_left && x != _clamp_right)
                x = clamp(x + (image_xscale * 8), _clamp_left, _clamp_right);
            
            if (moveCount <= 0 || x == _clamp_left || x == _clamp_right)
            {
                state = 1;
                
                if ((o07_Player.x < x && !faceLeft) || (o07_Player.x > x && faceLeft))
                {
                    sfxTrig = false;
                    state = 3;
                }
                else
                {
                    moveCount = 400;
                }
            }
            
            break;
        
        case 3:
            if (!sfxTrig)
            {
                with (o07__Game)
                    scrSfx(soundBossXBurrow, 50, false, false);
                
                sfxTrig = true;
            }
            
            with (o07_eBossX_Phase3_Head)
            {
                x = lerp(x, myBody.x + (32 * myBody.image_xscale), 0.5);
                y = lerp(y - 8, myBody.y + (24 * myBody.image_yscale), 0.5);
            }
            
            if (moveCount++ < 60 && (moveCount % 4) == 0)
            {
                y += (image_yscale * 8);
            }
            else if (moveCount++ == 60)
            {
                x = clamp(floor(o07_Player.x / 16) * 16, _clamp_left, _clamp_right);
            }
            else if (moveCount++ > 60 && (moveCount % 4) == 0)
            {
                if (moveCount < 80)
                {
                    x = clamp((floor(o07_Player.x / 16) * 16) + (o07_Player.image_xscale * scrChoose(-64, 64, 80)), _clamp_left, _clamp_right);
                    
                    if (o07_Player.x < x)
                        faceLeft = true;
                    else
                        faceLeft = false;
                    
                    if (moveCount == 72)
                    {
                        flip = !flip;
                        y = lerp(o07__Game.areaY + o07__Game.areaHeight, o07__Game.areaY, flip);
                    }
                    
                    with (o07_eBossX_Phase3_Ball)
                    {
                        if (state == 0)
                        {
                            y = other.y;
                            x = other.x;
                            depth = 200001;
                        }
                    }
                    
                    with (o07_eBossX_Phase3_Head)
                    {
                        y = other.y;
                        x = other.x;
                        depth = 200000;
                    }
                }
                
                y -= (image_yscale * 8);
                
                if (!place_meeting(x, y, obj_floor))
                {
                    state = 1;
                    moveCount = 400;
                }
            }
            
            break;
        
        case 4:
            if ((moveCount++ % 4) == 0 && !place_meeting(x - (image_xscale * 8), y, obj_floor) && x != _clamp_left && x != _clamp_right)
            {
                x = clamp(x - (image_xscale * 8), _clamp_left, _clamp_right);
            }
            else if (place_meeting(x - (image_xscale * 8), y, obj_floor) || x == _clamp_left || x == _clamp_right)
            {
                with (o07_eBossX_Phase3_Head)
                {
                    if (state != 2)
                    {
                        with (o07__Game)
                            scrSfx(soundBossXShieldUp, 50, false, false);
                        
                        state = 2;
                        shieldCount = shieldOnThresh;
                        other.moveCount = 0;
                        
                        with (o07_eGravEater)
                            instance_destroy();
                        
                        with (o07_eGravEater2)
                            instance_destroy();
                    }
                }
                
                var _ballCount = 0;
                
                with (o07_eBossX_Phase3_Ball)
                {
                    if (state == 1)
                        _ballCount++;
                }
                
                if ((moveCount > 600 && _ballCount <= 2) || !instance_exists(o07_eBossX_Phase3_Ball) || moveCount > 1200)
                {
                    with (o07_eBossX_Phase3_Head)
                    {
                        state = 0;
                        canGrow = true;
                    }
                    
                    state = 1;
                    moveCount = 500;
                }
            }
            
            break;
        
        case 5:
            break;
        
        case UnknownEnum.Value_m99:
            speed = 0;
            invincibility = 9999;
            
            if (moveCount > 0)
            {
                moveCount -= 1;
                break;
            }
            
            instance_destroy();
    }
    
    x = clamp(x, _clamp_left, _clamp_right);
    
    with (o07_eBossX_Phase3_Ball)
    {
        if (state == 0)
        {
            x += (other.x - _xprev);
            y += (other.y - _yprev);
        }
    }
    
    with (o07_eBossX_Phase3_Head)
    {
        x += (other.x - _xprev);
        y += (other.y - _yprev);
    }
    
    with (o07__EnemyShot)
    {
        if ((speed == 1 && x < (camera_get_view_x(view_get_camera(0)) - 8)) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 8))
            instance_destroy();
    }
}

enum UnknownEnum
{
    Value_m99 = -99
}
