function scr07_BossHang()
{
    switch (state)
    {
        case -1:
        case -2:
            speed = 0;
            shotCount = shotCountMax;
            var _lockdoors = false;
            
            with (o07_Player)
            {
                if (o07__Game.state == 0)
                {
                    if (ds_grid_get(o07__Game.areaGrid, x div o07__Game.screenWidth, y div o07__Game.screenHeight) == ds_grid_get(o07__Game.areaGrid, other.x div o07__Game.screenWidth, other.y div o07__Game.screenHeight))
                        _lockdoors = true;
                }
            }
            
            if (_lockdoors && !active)
            {
                muteBGM();
                
                if (state == -1)
                {
                    with (o07__Game)
                        scrSfx(soundBossWarning, 80);
                }
                
                o07__Game.bossActive = true;
                o07__Game.cutsceneActive = 1;
                o07__Game.cutsceneFocusX = x;
                o07__Game.cutsceneFocusY = y;
                active = true;
            }
            
            if (o07__Game.cutsceneActive == 2 && !instance_exists(oTextBox) && active)
            {
                if (state == -1)
                    scrDrawTextBoxSplit(scrString("boss_hang_intro"));
                
                state = 0;
            }
            
            break;
        
        case 0:
            if (o07__Game.cutsceneActive)
            {
                x = xprevious;
                y = yprevious;
                exit;
            }
            
            speed = 0;
            
            if (!instance_exists(oTextBox))
            {
                scr07_BGM(1);
                state = 1;
                moveCount = 120;
                weakSpot = 4;
                alarm[1] = 1;
                o07__Game.bossActive = true;
            }
            
            break;
        
        case 1:
            speed = 0;
            
            if (moveCount > 0)
            {
                moveCount -= 1;
                
                if (moveCount == 60 && hp < 250)
                {
                    with (o07__Game)
                        scrSfx(soundEnemyHomingShot, 40, false, false);
                    
                    var obj = instance_create(x, y + 32, o07_eHoming);
                    obj.direction = 270;
                }
                else if (moveCount == 40 && hp < 500)
                {
                    with (o07__Game)
                        scrSfx(soundEnemyHomingShot, 40, false, false);
                    
                    var obj = instance_create(x, y + 32, o07_eHoming);
                    obj.direction = 270;
                }
                else if (moveCount == 20)
                {
                    with (o07__Game)
                        scrSfx(soundEnemyHomingShot, 40, false, false);
                    
                    var obj = instance_create(x, y + 32, o07_eHoming);
                    obj.direction = 270;
                    
                    if (weakSpot == 0)
                    {
                        weakSpot = 4;
                        sprite_index = s07_eBossHang;
                    }
                    else
                    {
                        weakSpot = 0;
                        sprite_index = s07_eBossHangVuln;
                    }
                }
            }
            else
            {
                if (o07_Player.x < x)
                    hspeed = -1;
                else
                    hspeed = 1;
                
                image_speed = 0.5;
                state = 2;
                moveCount = 60;
            }
            
            break;
        
        case 2:
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                speed = 0;
                image_speed = 0.1;
                state = 1;
                moveCount = 480 - max(240, maxHP - hp);
                
                if (moveCount < 61)
                    moveCount = 61;
            }
            
            break;
        
        case -99:
            speed = 0;
            invincibility = 9999;
            
            if (moveCount > 0)
                moveCount -= 1;
            else
                instance_destroy();
            
            break;
    }
    
    if (state != -99 && flyCount-- <= 0)
    {
        if (speed == 0 && moveCount > 59)
        {
            if (instance_number(o07_eFly) < 12)
            {
                with (instance_create(x - 16, y, o07_eFly))
                {
                    hp = maxHP - 1;
                    hspeed = scrRandom(-3);
                    vspeed = scrRandom(2);
                    
                    with (o07_EnemyRespawner)
                    {
                        if (owner == other.id)
                            instance_destroy();
                    }
                }
                
                with (instance_create(x + 16, y, o07_eFly))
                {
                    hp = maxHP - 1;
                    hspeed = scrRandom(3);
                    vspeed = scrRandom(2);
                    
                    with (o07_EnemyRespawner)
                    {
                        if (owner == other.id)
                            instance_destroy();
                    }
                }
            }
            
            if (hp < 200)
                flyCount = flyCountMin;
            else
                flyCount = flyCountMax;
        }
        else
        {
            flyCount = 1;
        }
    }
}
