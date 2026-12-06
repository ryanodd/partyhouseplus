function scr07_BossXPhase1()
{
    switch (state)
    {
        case -1:
            instance_activate_object(o07_eBossX_MeatWall);
            
            with (o07_eBossX_MeatWall)
                visible = true;
            
            if (moveCount > 0)
            {
                moveCount--;
                break;
            }
            
            speed = 0;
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
            sprite_index = s07_eBossXUnit_Walk;
            
            if (instance_exists(o07_Player))
            {
                if (hspd == 0 && (moveCount % 30) < 16)
                {
                    if ((moveCount % 60) < 30)
                    {
                        if (o07_Player.x < x)
                            faceLeft = true;
                        else
                            faceLeft = false;
                    }
                    
                    if (faceLeft)
                        hspd = -1.5;
                    else
                        hspd = 1.5;
                    
                    image_index = (image_index + 1) % 4;
                    image_speed = 0.1;
                }
                
                if ((floor(image_index) == 0 || floor(image_index) == 2) && hspd != 0)
                {
                    hspd = 0;
                    image_speed = 0;
                    image_index = floor(image_index / 2) * 2;
                    moveCount = floor(moveCount / 30) * 30;
                }
            }
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else if (hspd == 0)
            {
                image_speed = 0;
                hspd = 0;
                moveCurr = (moveCurr + 1) % ds_list_size(moveList);
                
                if (moveCurr == 0)
                    scrShuffle(moveList);
                
                var n = ds_list_find_value(moveList, moveCurr);
                
                switch (n)
                {
                    case 0:
                        if (o07_Player.x < x)
                            faceLeft = true;
                        
                        state = 2;
                        moveCount = 45;
                        break;
                    
                    case 1:
                        if (o07_Player.x < x)
                            faceLeft = true;
                        else
                            faceLeft = false;
                        
                        state = 3;
                        moveCount = 60;
                        break;
                    
                    case 2:
                        if (o07_Player.x < x)
                            faceLeft = true;
                        else
                            faceLeft = false;
                        
                        state = 4;
                        moveCount = 60;
                        break;
                    
                    case 4:
                        state = 5;
                        moveCount = clamp(floor((hp + 100) / 50), 30, 120);
                        break;
                }
            }
            
            break;
        
        case 2:
            sprite_index = s07_eBossXUnit_Dash;
            
            if (moveCount > 40)
            {
                moveCount -= 1;
            }
            else if (place_meeting(x, y + image_yscale, obj_floor))
            {
                if (faceLeft)
                    hspd -= 0.5;
                else
                    hspd += 0.5;
                
                if (place_meeting(x + hspd, y, obj_floor))
                {
                    with (o07__Game)
                        scrSfx(soundBossXBonk, 60);
                    
                    hspd = 0;
                    state = 8;
                    scr07_BossXRoom().set_shift(image_xscale, 10);
                    moveCount = 240;
                }
            }
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                state = 1;
                moveCount = 200;
            }
            
            break;
        
        case 3:
            sprite_index = s07_eBossXUnit_Shoot;
            image_index = 0;
            
            if (moveCount <= 45)
            {
                image_index = lerp(9, 0, moveCount / 45);
                
                if ((moveCount % 8) == 0)
                {
                    with (o07__Game)
                        scrSfx(soundBossXShotBurst, 38);
                    
                    var _shot;
                    
                    if (!flip)
                        _shot = scrCreateBullet(o07__EnemyShot, x + lengthdir_x(24, 90 - (moveCount * 2 * image_xscale)), y + lengthdir_y(24, 90 - (moveCount * 2 * image_xscale)), 90 - (moveCount * 2 * image_xscale), 0, 0, 6);
                    else
                        _shot = scrCreateBullet(o07__EnemyShot, x + lengthdir_x(24, 90 - (moveCount * 2 * image_xscale)), y - lengthdir_y(24, 90 - (moveCount * 2 * image_xscale)), point_direction(x, y, x + lengthdir_x(24, 90 - (moveCount * 2 * image_xscale)), y - lengthdir_y(24, 90 - (moveCount * 2 * image_xscale))), 0, 0, 6);
                    
                    _shot.direction -= clamp(angle_difference(_shot.direction, point_direction(_shot.x, _shot.y, o07_Player.x, o07_Player.y + (o07_Player.yscale * 8))) * 0.5, -15, 15);
                }
            }
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                state = 1;
                moveCount = 200;
            }
            
            break;
        
        case 4:
            sprite_index = s07_eBossXUnit_Shoot;
            image_index = 9;
            
            if (moveCount <= 45)
            {
                image_index = lerp(0, 9, moveCount / 45);
                
                if ((moveCount % 8) == 0)
                {
                    with (o07__Game)
                        scrSfx(soundBossXShotBurst, 38);
                    
                    var _shot;
                    
                    if (!flip)
                        _shot = scrCreateBullet(o07__EnemyShot, x + lengthdir_x(24, (90 + (moveCount * 2 * image_xscale)) - (90 * image_xscale)), (y - 8) + lengthdir_y(24, (90 + (moveCount * 2 * image_xscale)) - (90 * image_xscale)), (90 + (moveCount * 2 * image_xscale)) - (90 * image_xscale), 0, 0, 6);
                    else
                        _shot = scrCreateBullet(o07__EnemyShot, x + lengthdir_x(24, (90 + (moveCount * 2 * image_xscale)) - (90 * image_xscale)), y - (-8 + lengthdir_y(24, (90 + (moveCount * 2 * image_xscale)) - (90 * image_xscale))), point_direction(x, y, x + lengthdir_x(24, (90 + (moveCount * 2 * image_xscale)) - (90 * image_xscale)), y - (-8 + lengthdir_y(24, (90 + (moveCount * 2 * image_xscale)) - (90 * image_xscale)))), 0, 0, 6);
                    
                    _shot.direction -= clamp(angle_difference(_shot.direction, point_direction(_shot.x, _shot.y, o07_Player.x, o07_Player.y + (o07_Player.yscale * 8))) * 0.5, -15, 15);
                }
            }
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                state = 1;
                moveCount = 200;
            }
            
            break;
        
        case 5:
            sprite_index = s07_eBossXUnit_Crouch;
            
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
                
                sprite_index = s07_eBossXUnit_Jump;
                hspd = 0;
            }
            
            break;
        
        case 6:
            if (!place_meeting(x, y + image_yscale, obj_floor))
            {
                sprite_index = s07_eBossXUnit;
            }
            else if (sprite_index != s07_eBossXUnit_Crouch)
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
                
                sprite_index = s07_eBossXUnit_Crouch;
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
                moveCount = floor(hp / 50);
                
                if (o07_Player.x < x)
                    faceLeft = true;
                else
                    faceLeft = false;
            }
            
            break;
        
        case 7:
            state = 1;
            moveCount = floor(hp / 50);
            break;
        
        case 8:
            hspd = 0;
            sprite_index = s07_eBossXUnit_Stun;
            weakSpot = 0;
            
            if ((moveCount % 20) == 0)
            {
                with (instance_create(x, y, oFX_CloudPuff))
                {
                    vspeed = -image_yscale * scrIRandomRange(1, 2);
                    hspeed = scrIRandomRange(-2, 2);
                }
            }
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                weakSpot = 4;
                state = 1;
                moveCount = floor(hp / 50);
            }
            
            break;
        
        case 9:
            if (moveCount == 60)
            {
                with (o07__Game)
                    scrSfx(soundBossXGrab, 40);
            }
            
            sprite_index = s07_eBossXUnit_Shoot;
            image_index = 0;
            image_speed = 0;
            
            if (grabPlayer)
            {
                with (o07_Player)
                {
                    x = other.x + (other.image_xscale * 24);
                    y = other.y - (other.image_yscale * 8);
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
                    x = other.x + (other.image_xscale * 24);
                    y = other.y - (other.image_yscale * 8);
                    hspd = other.image_xscale * 8;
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
                moveCount = floor(hp / 50);
            }
            
            break;
        
        case -99:
            hspd = 0;
            
            if (moveCount > 140)
                sprite_index = s07_eBossXUnit_Crouch;
            else
                sprite_index = s07_eBossXUnitRed_Crouch;
            
            speed = 0;
            invincibility = 9999;
            
            if (moveCount > 0)
            {
                moveCount -= 1;
                break;
            }
            
            instance_destroy();
    }
}
