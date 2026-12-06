event_inherited();

if (global.textboxExists || invincibility < 0 || dying > 0 || !scrTransitionDone() || !instance_exists(oPlayer))
{
    speed = 0;
    exit;
}

if (global.g10_playerIsDead)
{
    state = 0;
    speed = 0;
    
    if (sprite_index != s10_OctoVanish)
    {
        sprite_index = s10_OctoVanish;
        image_index = 0;
        image_speed = 0.2;
        warpTime = 0;
    }
}

tentacleCount = clamp(((hpMax - hp) / hpMax) * 8, 0, 8);

switch (state)
{
    case -1:
        state = 0;
        break;
    
    case 0:
        speed = 0;
        
        if (oPlayer.y > (room_height - 16))
            break;
        
        if (scrOnScreenEx(128) && warningRange == 0)
        {
            scr10_DrPopup(warningTextNear, 3, -1, false);
            warningRange = 1;
        }
        else if (!scrOnScreenEx(64) && warningRange == 2)
        {
            scr10_DrPopup(warningTextSafe, 7, -1, false);
            warningRange = -1;
        }
        else if (!scrOnScreenEx(192))
        {
            warningTime = 0;
        }
        
        if (scrOnScreenEx(-32) && sprite_index == s10_Octo)
        {
            if (warningRange == 1)
            {
                scr10_DrPopup(warningTextOnScreen, 6, -1, false);
                warningRange = 2;
            }
        }
        
        if (sprite_index == s10_Octo && scrDistToPlayer() < 160 && collision_line(x, y, oPlayer.x, oPlayer.y, obj_floor, true, false) == -4 && sign(x - oPlayer.x) == sign(faceLeft - 0.5))
        {
            shotCount = 30;
            warpTime = 0;
            moveCount = 200;
            warningTime++;
            
            if (warningTime > 120 && global.cheatID != 2)
            {
                o10_Game.boss = id;
                o10_Game.bossCount = 480;
                scr10_DrPopup(warningTextSpotted, 4, -1, true);
                state = 1;
                warpTime = 0;
            }
        }
        else
        {
            if (moveCount-- <= 0)
            {
                if (xVel == 0)
                    xVel = scrChoose(-0.5, 0.5);
                else
                    xVel = 0;
                
                moveCount = 120 + scrIRandom(60);
            }
            
            if (warpTime-- <= -240)
            {
                if (sprite_index != s10_OctoVanish)
                {
                    sprite_index = s10_OctoVanish;
                    image_index = 0;
                    image_speed = 0.2;
                    warpTime = 0;
                    
                    if (scrOnScreenEx(-64) && warningRange == 2)
                    {
                        scr10_DrPopup(warningTextVanish, 1, -1, false);
                        warningRange = 3;
                    }
                }
                else
                {
                    image_speed = -0.2;
                    warpTime = 0;
                    
                    if (scrOnScreenEx(-64) && warningRange == 3)
                    {
                        scr10_DrPopup(warningTextAppear, 6, -1, false);
                        warningRange = 4;
                    }
                }
            }
        }
        
        if (!place_meeting(x + xVel, y, obj_floor) && position_meeting(x + (xVel * 16), y + 24, obj_floor))
            x += xVel;
        else
            xVel = -xVel;
        
        if (sprite_index == s10_OctoVanish)
        {
            image_index = clamp(image_index, 0.2, 4);
            
            if (image_speed < 0 && image_index == 0.2)
            {
                sprite_index = s10_Octo;
                image_speed = 0.2;
                warpTime = 0;
            }
        }
        
        if (shotCount-- <= 0)
        {
            faceLeft = !faceLeft;
            shotCount = 120 + scrIRandom(120);
        }
        
        break;
    
    case 1:
        if (oPlayer.x < x)
            faceLeft = true;
        else
            faceLeft = false;
        
        if ((spawn % 5) == 4)
            image_index = 1;
        
        if (shotCount-- <= 0)
        {
            spawn++;
            
            if ((spawn % 5) == 0)
            {
                scrSfx(sfx_shot11, 40);
                var tx = image_xscale * 8;
                
                for (var i = -2; i <= 2; i++)
                {
                    var obj = instance_create(x + tx, y + (12 * image_yscale), o10__EnemyShot);
                    obj.direction = point_direction(obj.x, obj.y, oPlayer.x, oPlayer.y) + (i * 10) + (i * 10 * shotNum);
                    obj.speed = 5 + (1 * (1 - (hp / hpMax)));
                    obj.friction = 0.15;
                    obj.alarm[0] = 30 + scrIRandomRange(-5, 5);
                }
                
                if (shotNum < clamp(floor(3 * (1 - (hp / hpMax))), 0, 3))
                {
                    shotCount = 35;
                    shotNum++;
                }
                else
                {
                    shotCount = shotCountMax;
                    shotNum = 0;
                    spawn = 0;
                }
            }
            
            if (instance_number(o10_eOctoTentacle) < tentacleCount)
            {
                for (var i = 0; i < tentacleCount; i++)
                {
                    var tentaclePosX = x;
                    var tentaclePosY = y;
                    var tentaclePosDir = 0;
                    var _onsurface = false;
                    
                    repeat (64)
                    {
                        if (position_meeting(tentaclePosX - 4, tentaclePosY, obj_floor))
                        {
                            tentaclePosDir = 0;
                            _onsurface = true;
                            break;
                        }
                        else if (position_meeting(tentaclePosX + 4, tentaclePosY, obj_floor))
                        {
                            tentaclePosDir = 180;
                            _onsurface = true;
                            break;
                        }
                        else if (position_meeting(tentaclePosX, tentaclePosY + 4, obj_floor))
                        {
                            tentaclePosDir = 90;
                            _onsurface = true;
                            break;
                        }
                        else if (position_meeting(tentaclePosX, tentaclePosY - 4, obj_floor))
                        {
                            tentaclePosDir = 270;
                            _onsurface = true;
                            break;
                        }
                        
                        tentaclePosX += lengthdir_x(4, i * 45);
                        tentaclePosY += lengthdir_y(4, i * 45);
                    }
                    
                    if (_onsurface)
                    {
                        tentaclePosX = (floor(tentaclePosX / 16) * 16) + 8;
                        tentaclePosY = (floor(tentaclePosY / 16) * 16) + 8;
                        
                        if (!place_meeting(tentaclePosX - lengthdir_x(8, tentaclePosDir), tentaclePosY - lengthdir_y(8, tentaclePosDir), o10_eOctoTentacle))
                        {
                            with (instance_create(tentaclePosX - lengthdir_x(8, tentaclePosDir), tentaclePosY - lengthdir_y(8, tentaclePosDir), o10_eOctoTentacle))
                                image_angle = tentaclePosDir;
                        }
                    }
                    else
                    {
                        tentaclePosX = o10_Player.x - 8;
                        tentaclePosY = o10_Player.y - 8;
                        var _dir = 270;
                        _onsurface = false;
                        
                        repeat (4)
                        {
                            repeat (24)
                            {
                                if (position_meeting(tentaclePosX - 4, tentaclePosY, obj_floor))
                                {
                                    tentaclePosDir = 0;
                                    _onsurface = true;
                                    break;
                                }
                                else if (position_meeting(tentaclePosX + 4, tentaclePosY, obj_floor))
                                {
                                    tentaclePosDir = 180;
                                    _onsurface = true;
                                    break;
                                }
                                else if (position_meeting(tentaclePosX, tentaclePosY + 4, obj_floor))
                                {
                                    tentaclePosDir = 90;
                                    _onsurface = true;
                                    break;
                                }
                                else if (position_meeting(tentaclePosX, tentaclePosY - 4, obj_floor))
                                {
                                    tentaclePosDir = 270;
                                    _onsurface = true;
                                    break;
                                }
                                
                                tentaclePosX += lengthdir_x(4, _dir);
                                tentaclePosY += lengthdir_y(4, _dir);
                            }
                            
                            if (_onsurface)
                                break;
                            
                            tentaclePosX = o10_Player.x - 8;
                            tentaclePosY = o10_Player.y - 8;
                            _dir += (90 * image_xscale);
                        }
                        
                        tentaclePosX = (floor(tentaclePosX / 16) * 16) + 8;
                        tentaclePosY = (floor(tentaclePosY / 16) * 16) + 8;
                        
                        if (_onsurface && !place_meeting(tentaclePosX - lengthdir_x(8, tentaclePosDir), tentaclePosY - lengthdir_y(8, tentaclePosDir), o10_eOctoTentacle))
                        {
                            with (instance_create(tentaclePosX - lengthdir_x(8, tentaclePosDir), tentaclePosY - lengthdir_y(8, tentaclePosDir), o10_eOctoTentacle))
                                image_angle = tentaclePosDir;
                        }
                    }
                }
            }
        }
        
        var _allretracted = true;
        
        if (moveCount-- <= 0)
        {
            if (scrDistToPlayer() > 128)
            {
                if (_allretracted)
                {
                    warpTime = 0;
                    state = 2;
                    xVel = 0;
                }
            }
            else
            {
                if (xVel == 0)
                {
                    xVel = scrChoose(-0.5, 0.5);
                    moveCount = 160;
                }
                else
                {
                    xVel *= 0;
                }
                
                moveCount = 30 + scrIRandom(scrDistToPlayer() / 2);
            }
        }
        
        if (!place_meeting(x + xVel, y, obj_floor) && position_meeting(x + (xVel * 16), y + (28 * image_yscale), obj_floor))
            x += xVel;
        else if (moveCount < -60)
            moveCount = 60;
        
        break;
    
    case 2:
        var _dist = 10000;
        
        if (warpTime == 0)
        {
            var _posx = x;
            var _posy = y;
            var xx = (((o10_Player.x div 16) * 16) - 96) + 8;
            
            while (xx < (((o10_Player.x div 16) * 16) + 96 + 8))
            {
                var yy = (((o10_Player.y div 16) * 16) - 96) + 8;
                
                while (yy < (((o10_Player.y div 16) * 16) + 96 + 8))
                {
                    if (!place_meeting(xx, yy, obj_floor) && ((position_meeting(xx, yy + 24, obj_floor) && position_meeting(xx - 16, yy + 24, obj_floor) && position_meeting(xx + 16, yy + 24, obj_floor)) || (position_meeting(xx, yy - 32, obj_floor) && position_meeting(xx - 16, yy - 32, obj_floor) && position_meeting(xx + 16, yy - 32, obj_floor))))
                    {
                        if (point_distance(o10_Player.x, o10_Player.y, xx, yy) < _dist)
                        {
                            _posx = xx;
                            _posy = yy;
                            _dist = point_distance(o10_Player.x, o10_Player.y, xx, yy);
                        }
                    }
                    
                    yy += 16;
                }
                
                xx += 16;
            }
            
            warptoX = _posx;
            warptoY = _posy;
        }
        
        warpTime++;
        
        if (warpTime < 48)
        {
            sprite_index = s10_OctoVanish;
            image_index = lerp(0, 4, min((warpTime * 2) / 48, 1));
        }
        else if (warpTime < 98)
        {
            x = warptoX;
            y = warptoY;
            sprite_index = s10_OctoVanish;
            image_index = lerp(4, 0, min(((warpTime - 48) * 2) / 48, 1));
            
            if (!place_meeting(warptoX, warptoY + 8, obj_floor))
                image_yscale = -1;
            else
                image_yscale = 1;
        }
        else
        {
            sprite_index = s10_Octo;
            warpTime = 0;
            state = 1;
            xVel = scrChoose(-0.5, 0.5);
            moveCount = moveCountMax;
        }
        
        break;
}
