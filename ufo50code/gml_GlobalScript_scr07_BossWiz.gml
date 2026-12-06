function scr07_BossWiz()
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
                    scrDrawTextBoxSplit(scrString("boss_wiz_intro"));
                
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
                state = 2;
                moveCount = 60;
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
                shotCount = shotCountMax;
                sprite_index = s07_eBossWizThrow;
            }
            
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
                
                if (instance_place(x, y - sprite_height, obj_floor))
                    direction = rand(180, 360);
                else if (instance_place(x, y + sprite_height, obj_floor))
                    direction = rand(0, 180);
                else
                    direction = rand(1, 360);
                
                if (instance_place(x + hspeed, y, obj_floor))
                    hspeed = 0;
                
                if (instance_place(x, y + vspeed, obj_floor))
                    vspeed = 0;
                
                speed = 2;
                moveCount = moveCountMax;
                rotateGhostCount = scrChoose(0, floor((1 - (hp / maxHP)) * 6));
            }
            
            break;
        
        case 3:
            if (moveCount == 60)
                noLeech = true;
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                if (rotateGhostCount > 0)
                    state = 5;
                else
                    state = 4;
                
                speed = 0;
                
                if (state == 4)
                    moveCount = waitCountMax;
                else if (state == 5)
                    moveCount = waitCountMax * 5;
                
                rotateAngle = scrRandom(360);
                sprite_index = s07_eBossWizThrow;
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
                
                if (instance_place(x + hspeed, y, obj_floor))
                    hspeed = 0;
                
                if (instance_place(x, y + vspeed, obj_floor))
                    vspeed = 0;
                
                moveCount = moveCountMax;
            }
            
            break;
        
        case 5:
            if (moveCount > 20)
            {
                x = o07_Player.x + lengthdir_x(rotateDistance, rotateAngle);
                y = o07_Player.y + lengthdir_y(rotateDistance * 0.8, rotateAngle);
            }
            else
            {
                x = lerp(xstart, o07_Player.x + lengthdir_x(rotateDistance, rotateAngle), moveCount / 20);
                y = lerp(ystart, o07_Player.y + lengthdir_y(rotateDistance * 0.8, rotateAngle), moveCount / 20);
            }
            
            var anglePrev = rotateAngle + 22.5;
            rotateDistance = approach(rotateDistance, 96, 1);
            
            if (moveCount > 40)
                rotateAngle += 2;
            
            if (((rotateAngle + 22.5) % 135) < (anglePrev % 135))
                scrCreateBullet(o07_eSlice, x, y, -1, o07_Player.x, o07_Player.y, 3);
            
            if (moveCount-- <= 0)
            {
                state = 1;
                x = xstart;
                y = ystart;
                moveCount = moveCountMax * 3;
                rotateDistance = 208;
                noLeech = false;
            }
            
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
    
    if (state <= 0 || ((state == 3 || state == 5) && sprite_index == s07_eBossWiz))
        exit;
    
    if (shotCount < 20)
    {
        sprite_index = s07_eBossWizThrow;
        
        if (shotCount < 10)
            image_index = 3;
        else
            image_index = 0;
    }
    else
    {
        sprite_index = s07_eBossWiz;
    }
    
    if (shotCount-- <= 0)
    {
        if (o07_Player.y < y)
        {
            scrCreateBullet(o07_eSlice, x, y, 135, -1, -1, 3);
            scrCreateBullet(o07_eSlice, x, y, 45, -1, -1, 3);
        }
        else
        {
            scrCreateBullet(o07_eSlice, x, y, 315, -1, -1, 3);
            scrCreateBullet(o07_eSlice, x, y, 225, -1, -1, 3);
        }
        
        shotCount = shotCountMax;
    }
    
    shotCountMax = max(floor(hp / 10) + 40, 60);
}

enum UnknownEnum
{
    Value_m99 = -99
}
