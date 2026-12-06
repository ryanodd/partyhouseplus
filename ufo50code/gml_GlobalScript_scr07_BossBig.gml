function scr07_BossBig()
{
    switch (state)
    {
        case -1:
        case -2:
            speed = 0;
            shotCount = shotCountMax;
            changeWeakSpotCount = changeWeakSpotMax;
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
                    scrDrawTextBoxSplit(scrString("boss_big_intro"));
                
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
            shotCount = shotCountMax;
            changeWeakSpotCount = changeWeakSpotMax;
            
            if (!instance_exists(oTextBox))
            {
                scr07_BGM(1);
                state = 2;
                moveCount = 60;
                weakSpot = 1;
                alarm[1] = 1;
                o07__Game.bossActive = true;
            }
            
            break;
        
        case 1:
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                state = 2;
                speed = 0;
                moveCount = waitCountMax;
                
                if (hp < (maxHP * 0.5))
                {
                    with (o07__Game)
                        scrSfx(soundEnemyZap, 50, false, false);
                    
                    if (weakSpot == 1)
                    {
                        var obj = instance_create(x - 4, y - 32 - 32, o07_eElecVert);
                        obj.vspeed = -2;
                    }
                    else if (weakSpot == 2)
                    {
                        var obj = instance_create(x - 48 - 32, y - 4, o07_eElec);
                        obj.hspeed = -2;
                        obj = instance_create(x + 48, y - 4, o07_eElec);
                        obj.hspeed = 2;
                    }
                    else if (weakSpot == 3)
                    {
                        var obj = instance_create(x - 4, y + 32, o07_eElecVert);
                        obj.vspeed = 2;
                    }
                }
            }
            
            with (o07_eDropper)
                spawnMaxDrop = floor((1 - (other.hp / other.maxHP)) * 5);
            
            break;
        
        case 2:
            speed = 0;
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                state = 3;
                
                if (place_meeting(x, y - sprite_height, obj_floor))
                    direction = rand(180, 360);
                else if (place_meeting(x, y + sprite_height, obj_floor))
                    direction = rand(0, 180);
                else
                    direction = rand(1, 360);
                
                if (place_meeting(x + (sign(hspeed) * 4), y, obj_floor))
                    hspeed = 0;
                
                if (place_meeting(x, y + (sign(vspeed) * 4), obj_floor))
                    vspeed = 0;
                
                speed = 2;
                moveCount = moveCountMax;
            }
            
            break;
        
        case 3:
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                state = 4;
                speed = 0;
                moveCount = waitCountMax;
            }
            
            break;
        
        case 4:
            speed = 0;
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                state = 1;
                move_towards_point(o07_Player.x, o07_Player.y, 2);
                
                if (place_meeting(x + (sign(hspeed) * 4), y, obj_floor))
                    hspeed = 0;
                
                if (place_meeting(x, y + (sign(vspeed) * 4), obj_floor))
                    vspeed = 0;
                
                moveCount = moveCountMax;
            }
            
            break;
        
        case -99:
            speed = 0;
            invincibility = 9999;
            
            if (moveCount > 0)
                moveCount -= 1;
            else
                instance_destroy();
            
            exit;
            break;
    }
    
    if (shotCount-- <= 0)
    {
        if (speed == 0 && moveCount > 59)
        {
            with (o07__Game)
                scrSfx(soundEnemySlowshot, 40, false, false);
            
            var _angle = 22.5 * scrIRandomRange(1, 4);
            
            with (scrCreateBullet(o07__EnemyShot, x, y, _angle, o07_Player.x, o07_Player.y, 2))
            {
                sprite_index = s07_eShotSlow;
                depth = other.depth - 1;
            }
            
            with (scrCreateBullet(o07__EnemyShot, x, y, _angle + 90, o07_Player.x, o07_Player.y, 2))
            {
                sprite_index = s07_eShotSlow;
                depth = other.depth - 1;
            }
            
            with (scrCreateBullet(o07__EnemyShot, x, y, _angle + 180, o07_Player.x, o07_Player.y, 2))
            {
                sprite_index = s07_eShotSlow;
                depth = other.depth - 1;
            }
            
            with (scrCreateBullet(o07__EnemyShot, x, y, _angle + 270, o07_Player.x, o07_Player.y, 2))
            {
                sprite_index = s07_eShotSlow;
                depth = other.depth - 1;
            }
            
            if (hp < 30)
                shotCountMax = 30;
            else if (hp < 200)
                shotCountMax = 40;
            else if (hp < 400)
                shotCountMax = 60;
            
            shotCount = shotCountMax;
        }
    }
    
    if (state != 5)
        changeWeakSpotCount--;
    
    if (changeWeakSpotCount == 0)
    {
        weakSpot += 1;
        
        if (weakSpot > 3)
            weakSpot = 1;
        
        changeWeakSpotMax = max((hp div 100) * 100, 180);
        changeWeakSpotCount = changeWeakSpotMax;
    }
    
    if (place_meeting(x, y, obj_floor))
    {
        x = xprevious;
        y = yprevious;
    }
}
