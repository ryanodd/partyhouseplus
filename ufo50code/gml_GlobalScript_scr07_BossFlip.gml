function scr07_BossFlip()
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
                active = true;
            }
            
            if (!instance_exists(oTextBox) && active)
            {
                if (state == -1)
                    scrDrawTextBoxSplit(scrString("boss_flip_intro"));
                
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
                moveCount = 30;
                alarm[1] = 1;
                o07__Game.bossActive = true;
            }
            
            break;
        
        case 1:
            sprite_index = s07_eBossFlip;
            
            if (moveCount-- <= 0)
            {
                var n;
                
                if (abs(o07_Player.x - x) < 24)
                {
                    n = rand(2, 3);
                }
                else
                {
                    n = ds_list_find_value(moveList, moveCurr++ % ds_list_size(moveList));
                    
                    if (moveCurr == 0 && scrChoose(false, false, true))
                        scrShuffle(moveList);
                }
                
                if (n == 1)
                {
                    sprite_index = s07_eBossFlipSlice;
                    state = 2;
                }
                else if (n == 2)
                {
                    state = 3;
                    moveCount = 10;
                }
                else
                {
                    state = 4;
                    moveCount = hp div 40;
                }
            }
            
            break;
        
        case 2:
            break;
        
        case 3:
            sprite_index = s07_eBossFlipCrouch;
            
            if (moveCount-- <= 0)
            {
                state = 5;
                moveCount = 20;
                
                if (flip)
                    vspd = 4;
                else
                    vspd = -4;
                
                if (x < (camera_get_view_x(view_get_camera(0)) + 192))
                    hspd = 3;
                else
                    hspd = -3;
                
                if (faceLeft)
                {
                    if (hspd < 0)
                        sprite_index = s07_eBossFlipJumpF;
                    else
                        sprite_index = s07_eBossFlipJumpB;
                }
                else if (hspd > 0)
                {
                    sprite_index = s07_eBossFlipJumpF;
                }
                else
                {
                    sprite_index = s07_eBossFlipJumpB;
                }
            }
            
            break;
        
        case 4:
            sprite_index = s07_eBossFlipCrouch;
            
            if (moveCount-- <= 0)
            {
                state = 5;
                flip = !flip;
                moveCount = 10;
                
                if (flip)
                    vspd = 4;
                else
                    vspd = -4;
                
                if (hp < (maxHP * 0.5))
                {
                    if (x < (camera_get_view_x(view_get_camera(0)) + 192))
                        hspd = 3;
                    else
                        hspd = -3;
                }
                
                hspd = 0;
                spin = true;
            }
            
            break;
        
        case 5:
            sprite_index = s07_eBossFlipCrouch;
            spin = 0;
            hspd = 0;
            
            if (moveCount-- <= 0)
            {
                state = 1;
                moveCount = hp div 40;
                
                if (o07_Player.x < x)
                    faceLeft = true;
                else
                    faceLeft = false;
            }
            
            break;
        
        case -99:
            speed = 0;
            hspd = 0;
            vspd = 0;
            invincibility = 9999;
            
            if (moveCount-- <= 0)
                instance_destroy();
            
            exit;
            break;
    }
    
    if (shotCount-- <= 0)
    {
        if (speed == 0)
        {
            with (o07__Game)
                scrSfx(soundEnemyShot, 40, false, false);
            
            scrCreateBullet(o07__EnemyShot, x + (8 * image_xscale), y - (16 * image_yscale), -1, o07_Player.x, o07_Player.y, 2);
            
            if (hp < 600)
                shotCountMax = 60;
            
            if (hp < 400)
                shotCountMax = 40;
            
            if (hp < 200)
                shotCountMax = 30;
            
            shotCount = shotCountMax;
        }
    }
}
