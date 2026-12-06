if (o06_zPlayer.y > y)
    depth = o06_PlayerBall.depth + 1;
else
    depth = o06_PlayerBall.depth - 1;

aliveTime++;
o06__Game.safeZone = false;

switch (state)
{
    case 1:
        if (point_distance(x, y, oCamera.x, oCamera.y) <= 1)
        {
            if (stateCount == 0)
            {
                muteBGM();
                scrSfx(sfx_polyRumble00, 80);
            }
            
            stateCount++;
            
            if (stateCount < 120)
            {
                visible = stateCount % 2;
                
                if ((stateCount % 8) == 0)
                    oCamera.screen_shake_y = 2 * sign((stateCount % 16) - 0.5);
                
                var _dist = scrRandom(1);
                
                repeat (1)
                {
                    var _dir = scrIRandomRange(0, 360);
                    var _obj = instance_create(x + lengthdir_x(56 * _dist, _dir), y + lengthdir_y(16 * _dist, _dir), o06_RockChunk);
                    _obj.direction = 90;
                    _obj.speed = (rand(1, 2.5) / 10) + scrRandom(2 * (1 - _dist));
                }
            }
            else if (stateCount > 120)
            {
                visible = true;
                
                if ((stateCount % 60) == 0)
                {
                    oCamera.screen_shake_y = 6;
                    
                    if (image_index < 3)
                    {
                        mute(sfx_polyRumble00);
                        scrSfx(sfx_thud05, 50);
                        image_index++;
                        shaking = true;
                        
                        repeat (10)
                        {
                            var _dist = scrRandom(1);
                            var _dir = scrIRandomRange(180, 360);
                            var _obj = instance_create(x + lengthdir_x(56 * _dist, _dir), y + lengthdir_y(16 * _dist, _dir), o06_RockChunk);
                            _obj.direction = scrIRandomRange(45, 135);
                            _obj.speed = (rand(1, 5) / 10) + scrRandom(2 * (1 - _dist));
                            _obj.depth = depth - 1;
                        }
                    }
                    else if (!global.textboxExists)
                    {
                        state = 2;
                        stateCount = 0;
                        shaking = false;
                        talking = true;
                        var _textboxWidth = (global.g06_tw / 8) - 4;
                        var _str1 = scrStringSplit("cybergopher_intro_1", _textboxWidth, 3);
                        var _str2 = scrStringSplit("cybergopher_intro_2", _textboxWidth, 3);
                        scrDrawTextBoxEx(global.g06_tx, (global.g06_ty + 200) - global.g06_th, global.g06_tw, global.g06_th, -1000, _str1[0], _str1[1], _str1[2], _str2[0], _str2[1], _str2[2]);
                    }
                }
            }
        }
        
        break;
    
    case 2:
        if (stateCount == 0)
        {
            if (global.textboxExists)
            {
                break;
            }
            else
            {
                if (!bgmTrig)
                {
                    scrBGM(bgm00_boss01);
                    bgmTrig = true;
                }
                
                talking = false;
            }
        }
        
        var _pm = playerIsMoving;
        playerIsMoving = o06_zPlayer.isMoving;
        
        if (flashing > 0)
            flashing++;
        
        switch (myTurn)
        {
            case 0:
                image_index = approach(image_index, 1, 0.1);
                
                if (myPar <= 0 && !o06_zPlayer.isMoving)
                    myTurn = 1;
                
                break;
            
            case 1:
                if (point_distance(x, y, oCamera.x, oCamera.y) <= 1)
                {
                    var _frame = floor(image_index);
                    
                    if (stateCount == 0)
                        scrSfx(sfx_thud05, 50);
                    
                    stateCount++;
                    
                    if (stateCount > 100)
                    {
                        if ((stateCount % 4) < 2)
                            image_index = 4;
                        else
                            image_index = 3;
                    }
                    else
                    {
                        image_index = lerp(1, 3, min(stateCount / 60, 1));
                        
                        if (floor(image_index) != _frame)
                            scrSfx(sfx_thud05, 50);
                        
                        if ((stateCount % 20) == 0 && stateCount < 60)
                        {
                            repeat (10)
                            {
                                var _dist = scrRandom(1);
                                var _dir = scrIRandomRange(180, 360);
                                var _obj = instance_create(x + lengthdir_x(56 * _dist, _dir), y + lengthdir_y(16 * _dist, _dir), o06_RockChunk);
                                _obj.direction = scrIRandomRange(45, 135);
                                _obj.speed = (rand(1, 5) / 10) + scrRandom(5 * (1 - _dist));
                                _obj.depth = depth - 1;
                            }
                        }
                    }
                    
                    if (stateCount == 30)
                        flashing = 0;
                    
                    if (stateCount >= 200)
                    {
                        stateCount = 0;
                        myTurn = 2;
                        targetX = ((o06_zPlayer.x div 16) * 16) + 8;
                        targetY = ((o06_zPlayer.y div 16) * 16) + 8;
                        shots_fired = 0;
                    }
                }
                
                break;
            
            case 2:
                stateCount++;
                
                if ((stateCount % 4) < 2)
                    image_index = 4;
                else
                    image_index = 3;
                
                if ((stateCount % 10) == 0 && stateCount <= 10)
                    stateCount = 0;
                
                if (!playerIsMoving && _pm)
                {
                    if (targetX == x && targetY == y)
                    {
                        if (shots_fired >= (7 - (other.hp / 2)))
                        {
                            myTurn = 3;
                            stateCount = 0;
                        }
                        else
                        {
                            targetX = o06_zPlayer.x;
                            targetY = o06_zPlayer.y;
                        }
                    }
                    else
                    {
                        if (shots_fired == 0)
                            scrSfx(sfx_warn04, 60, false, false);
                        
                        shots_fired++;
                        
                        if (shots_fired >= 2)
                        {
                            scrSfx(sfx_explosion06, 70, false, false);
                            var _reaim = false;
                            
                            with (o06_zPlayer)
                            {
                                if (abs(x - other.targetX) <= 24 && abs(y - other.targetY) <= 24)
                                {
                                    o06__Game.golfStrokes = max(o06__Game.golfStrokes - 3, 0);
                                    zVel = 4;
                                    global.g06_inactive_time = 20;
                                    other.shots_fired++;
                                }
                                else if (other.shots_fired < (7 - (other.hp / 2)))
                                {
                                    _reaim = true;
                                }
                            }
                            
                            with (oEnemy)
                            {
                                if (abs(x - other.targetX) <= 24 && abs(y - other.targetY) <= 24)
                                {
                                    zVel = 3;
                                    isHurt = true;
                                    isMoving = true;
                                }
                            }
                            
                            instance_create(targetX, targetY, oFX_ExplosionBig);
                            
                            for (var i = 0; i < 5; i++)
                            {
                                var _dir = scrIRandom(360);
                                instance_create(targetX + lengthdir_x(32, _dir), targetY + lengthdir_y(32, _dir), oFX_ExplosionSmall);
                                var _fx = instance_create(targetX + lengthdir_x(24, _dir), targetY + lengthdir_y(24, _dir), o06_RockChunk);
                                _fx.speed = scrRandom(4);
                                _fx.direction = scrIRandomRange(45, 135);
                            }
                            
                            if (_reaim)
                            {
                                targetX = o06_zPlayer.x;
                                targetY = o06_zPlayer.y;
                            }
                            else
                            {
                                targetX = x;
                                targetY = y;
                            }
                        }
                    }
                }
                
                if (targetX == x && targetY == y && shots_fired >= (7 - (hp / 2)))
                {
                    if (stateCount <= 10)
                    {
                        stateCount = 20;
                    }
                    else if (stateCount >= 60)
                    {
                        myTurn = 3;
                        stateCount = 0;
                    }
                }
                
                break;
            
            case 3:
                if (point_distance(x, y, oCamera.x, oCamera.y) <= 1)
                {
                    if (stateCount == 0)
                        scrSfx(sfx_rumble01a, 70);
                    
                    stateCount++;
                    image_index = max(3 - (stateCount / 10), 0);
                    
                    if ((stateCount % 10) == 0 && stateCount <= 60)
                    {
                        repeat (10)
                        {
                            var _dist = scrRandom(1);
                            var _dir = scrIRandomRange(180, 360);
                            var _obj = instance_create(x + lengthdir_x(56 * _dist, _dir), y + lengthdir_y(16 * _dist, _dir), o06_RockChunk);
                            _obj.direction = scrIRandomRange(45, 135);
                            _obj.speed = (rand(1, 5) / 10) + scrRandom(5 * (1 - _dist));
                            _obj.depth = depth - 1;
                        }
                    }
                }
                
                if (stateCount > 60)
                    visible = stateCount % 2;
                
                if (stateCount == 120)
                {
                    scrSfx(sfx_crush00b, 70);
                    var _eclose = 0;
                    
                    for (var _n = 0; x == xprevious && y == yprevious && _n < 100; _n++)
                    {
                        with (o06_bCyberGopherMoveTo)
                        {
                            if (scrIRandom(2) == 0)
                            {
                                other.x = x;
                                other.y = y;
                                x = other.xprevious;
                                y = other.yprevious;
                                break;
                            }
                        }
                    }
                    
                    stateCount = 0;
                    visible = true;
                    myTurn = 0;
                    myPar = clamp(round(hp / 2) + 5, 5, 10);
                    event_user(EVENT_SPAWN_ENEMIES);
                }
                
                break;
        }
        
        if (hp <= 0)
        {
            sfxTrig = false;
            state = 3;
            stateCount = 0;
            var _textboxWidth = (global.g06_tw / 8) - 4;
            var _str1 = scrStringSplit("cybergopher_defeat_1", _textboxWidth, 3);
            var _str2 = scrStringSplit("cybergopher_defeat_2", _textboxWidth, 3);
            scrDrawTextBoxEx(global.g06_tx, (global.g06_ty + 200) - global.g06_th, global.g06_tw, global.g06_th, -1000, _str1[0], _str1[1], _str1[2], _str2[0], _str2[1], _str2[2]);
        }
        
        break;
    
    case 3:
        visible = true;
        shaking = true;
        
        if (!global.textboxExists)
        {
            if (!sfxTrig)
            {
                muteBGM();
                scrSfx(sfx_explosion08, 80);
                sfxTrig = true;
            }
            
            stateCount++;
            image_index = 3 - floor(stateCount / 30);
            
            if ((stateCount % 10) == 0)
                instance_create(x + scrIRandomRange(-48, 48), y + scrIRandomRange(-96, 8), oFX_ExplosionSmall);
            
            if ((stateCount % 20) == 0 && image_index <= 1)
            {
                repeat (5)
                    instance_create(x + scrIRandomRange(-48, 48), y + scrIRandomRange(-48, 8), oFX_ExplosionBig);
            }
            
            if (image_index == -1)
            {
                repeat (5)
                    instance_create(x + scrIRandomRange(-48, 48), y + scrIRandomRange(-48, 8), oFX_ExplosionBig);
                
                with (o06__Game)
                {
                    state = UnknownEnum.Value_200;
                    alarm[0] = 240;
                }
                
                if (scr06_CalcPercentCompletion() == 100)
                    scrWin(global.CHERRY_WIN);
                else
                    scrWin(global.GOLD_WIN);
                
                scrSaveGame(0);
                instance_destroy();
                exit;
            }
        }
        else
        {
            image_index = 3;
            stateCount++;
            
            if ((stateCount % 10) == 0)
            {
                instance_create(x + scrIRandomRange(-48, 48), y + scrIRandomRange(-96, 8), oFX_ExplosionSmall);
                
                if (global.textboxExists && stateCount > 10)
                    stateCount -= 10;
            }
        }
        
        break;
}

enum UnknownEnum
{
    Value_200 = 200
}
