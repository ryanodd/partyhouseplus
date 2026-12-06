if (o10_Game.spawnBosses)
    exit;

event_inherited();

if (global.textboxExists || invincibility < 0 || dying > 0)
{
    speed = 0;
    exit;
}

var _escapeToBase = !scrOnScreenEx(32) && o10_Game.boss == id;

if (o10_Game.boss == id)
{
    with (o10_Player)
    {
        if (place_meeting(x, y, o10_Base))
            _escapeToBase = 2;
    }
}

if (_escapeToBase)
{
    with (o10_Base)
    {
        if (scrOnScreenEx(-16))
            _escapeToBase = 2;
    }
    
    if (_escapeToBase == 2)
    {
        scr10_DrPopup(scrStringSplit("boss_lostFocus", 30, 2), 7, -1, true);
        state = 0;
        warningRange = 0;
        warningTime = 0;
        instance_deactivate_object(id);
        invincibility = -1200;
        x = xstart;
        y = ystart;
        o10_Game.boss = -4;
        exit;
    }
}

if (bump > 0 || stun > 0)
{
    bump = max(bump - 1, 0);
    stun = max(stun - 1, 0);
    speed *= 0.9;
    image_angle = 0;
    
    if (instance_place(x + hspeed, y, obj_floor))
    {
        repeat (abs(hspeed))
        {
            if (!place_meeting(x + sign(hspeed), y, obj_floor))
                x += sign(hspeed);
            else
                break;
        }
        
        hspeed = 0;
        bump = 0;
        stun = 0;
    }
    
    if (instance_place(x, y + vspeed, obj_floor))
    {
        repeat (abs(vspeed))
        {
            if (!place_meeting(x, y + sign(vspeed), obj_floor))
                y += sign(vspeed);
            else
                break;
        }
        
        vspeed = 0;
        bump = 0;
        stun = 0;
    }
    
    exit;
}

xVel += hspeed;
yVel += vspeed;
hspeed = 0;
vspeed = 0;
depth = 100;

if (state == 1)
    doesBump = true;
else
    doesBump = false;

if (global.g10_playerIsDead && state == 1)
{
    state = 0;
    speed = 0;
}

switch (state)
{
    case 0:
        var _attackMode = false;
        var _px = path_get_point_x(myPath, myPathCurrPoint);
        var _py = path_get_point_y(myPath, myPathCurrPoint);
        
        if (abs(_px - x) < 4 && abs(_py - y) < 4)
        {
            myPathCurrPoint = (myPathCurrPoint + 1) % path_get_number(myPath);
            _px = path_get_point_x(myPath, myPathCurrPoint);
            _py = path_get_point_y(myPath, myPathCurrPoint);
        }
        
        sprite_index = s10_GreatWhiteSwimSide;
        image_speed = 0.1;
        var _dir = point_direction(x, y, _px, _py);
        var _vx = lengthdir_x(1, _dir);
        var _vy = lengthdir_y(1, _dir);
        
        if (_px > (x + 2))
        {
            faceLeft = false;
            xVel = approach(xVel, _vx, 0.1);
        }
        else if (_px < (x - 2))
        {
            faceLeft = true;
            xVel = approach(xVel, _vx, 0.1);
        }
        else
        {
            sprite_index = s10_GreatWhiteSwimVert;
            xVel = approach(xVel, 0, 0.2);
            
            if (abs(y - _py) > 8)
                x -= sign(round(x) - _px);
        }
        
        if (_py > (y + 2))
            yVel = approach(yVel, _vy, 0.1);
        else if (_py < (y - 2))
            yVel = approach(yVel, _vy, 0.1);
        else
            yVel = approach(yVel, 0, 0.2);
        
        x += xVel;
        y += yVel;
        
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
        
        if (scrOnScreenEx(-32))
        {
            if (warningRange == 1)
                scr10_DrPopup(warningTextOnScreen, 6, -1, false);
            
            warningRange = 2;
            warningTime++;
            
            if (hp < o10_Game.sharkHP)
            {
                _attackMode = true;
            }
            else if (warningTime > 60)
            {
                with (o10_Player)
                {
                    if (abs(y - other.y) < 96 && abs(y - other.y) < abs(x - other.x) && abs(x - other.x) < 192)
                    {
                        if (x > other.x && !other.faceLeft && collision_line(x, y, other.x, other.y, obj_floor, 0, 0) == -4)
                            _attackMode = true;
                        else if (x < other.x && other.faceLeft && collision_line(x, y, other.x, other.y, obj_floor, 0, 0) == -4)
                            _attackMode = true;
                    }
                }
            }
        }
        else if (!scrOnScreenEx(192))
        {
            warningTime = 0;
        }
        
        if (_attackMode && o10_Game.currFuel > 0 && global.cheatID != 2)
        {
            o10_Game.boss = id;
            o10_Game.bossCount = 480;
            scr10_DrPopup(warningTextSpotted, 4, -1, true);
            
            if (place_meeting(x, y, obj_floor))
                state = 3;
            else
                state = 1;
        }
        
        moveCount = moveCountMax;
        break;
    
    case 1:
        var target = o10_Player;
        xVel = approach(xVel, sign(target.x - x) * (abs(target.x - x) > 96 || place_meeting(x, y + sign(target.y - y), obj_floor) * -(abs(target.x - x) < 64)), 0.1);
        yVel = approach(yVel, (sign(target.y - y) * (abs(target.y - y) > 16)) + lengthdir_x(0.5, current_time * 0.2), 0.1);
        
        if (moveCount-- <= 0)
        {
            if (sprite_index == s10_GreatWhiteSwimVert && scrOnScreenEx(64))
            {
                image_speed = 0.2;
                sprite_index = s10_GreatWhiteSwimSide;
                
                if (place_meeting(x, y, obj_floor))
                {
                    sprite_index = s10_GreatWhiteSwimVert;
                    
                    if (scrIRandom(warningTime) <= 5)
                    {
                        moveCount = 100;
                        warningTime = 1000;
                    }
                    else
                    {
                        sprite_index = s10_GreatWhiteSwimSide;
                        warningTime -= 10;
                        moveCount = 3;
                        
                        if (place_meeting(x - (sign(target.x - x) * 16), y, obj_floor) && !place_meeting(x + (sign(target.x - x) * 16), y, obj_floor))
                            xVel = sign(target.x - x) * 2;
                        else if (place_meeting(x + (sign(target.x - x) * 16), y, obj_floor) && !place_meeting(x - (sign(target.x - x) * 16), y, obj_floor))
                            xVel = -sign(target.x - x) * 2;
                        else if (place_meeting(x + 4, y, obj_floor) && !place_meeting(x - 4, y, obj_floor))
                            xVel = -2;
                        else if (place_meeting(x - 4, y, obj_floor) && !place_meeting(x + 4, y, obj_floor))
                            xVel = 2;
                        
                        if (place_meeting(x, y + (sign(yVel) * 8), obj_floor))
                        {
                            if (!place_meeting(x - 8, y, obj_floor))
                            {
                                repeat (16)
                                {
                                    if (place_meeting(x, y - 1, obj_floor))
                                        x--;
                                    else
                                        break;
                                }
                            }
                            else if (!place_meeting(x + 8, y, obj_floor))
                            {
                                repeat (16)
                                {
                                    if (place_meeting(x, y - 1, obj_floor))
                                        x++;
                                    else
                                        break;
                                }
                            }
                        }
                        
                        sprite_index = s10_GreatWhiteSwimVert;
                    }
                }
                else
                {
                    moveCount = 30;
                }
                
                break;
            }
            else
            {
                sfxTrig = false;
                warningTime = 1000;
                state = scrChoose(2, 2, 3);
                
                if (scrDistToPlayer() > 300 || !scrOnScreenEx(64))
                    state = 3;
                
                moveCount = 100;
                break;
            }
        }
        
        if (target.x < x)
        {
            if (!faceLeft)
            {
                moveCount = 20;
                sprite_index = s10_GreatWhiteSwimVert;
            }
            
            faceLeft = true;
        }
        else if (target.x > x)
        {
            if (faceLeft)
            {
                moveCount = 20;
                sprite_index = s10_GreatWhiteSwimVert;
            }
            
            faceLeft = false;
        }
        
        if (sprite_index != s10_GreatWhiteSwimVert && target.x > (x - 16) && target.x < (x + 16) && place_meeting(x, y - sign(y - target.y), obj_floor))
        {
            moveCount = 20;
            sprite_index = s10_GreatWhiteSwimVert;
        }
        else if (sprite_index == s10_GreatWhiteSwimVert)
        {
            if (place_meeting(x - (sign(target.x - x) * 16), y, obj_floor) && !place_meeting(x + (sign(target.x - x) * 16), y, obj_floor))
                xVel = approach(xVel, sign(target.x - x) * 2, 0.5);
            else if (place_meeting(x + (sign(target.x - x) * 16), y, obj_floor) && !place_meeting(x - (sign(target.x - x) * 16), y, obj_floor))
                xVel = approach(xVel, -sign(target.x - x) * 2, 0.5);
            else if (place_meeting(x - 4, y, obj_floor) && !place_meeting(x + 4, y, obj_floor))
                xVel = approach(xVel, 1, 0.1);
            else if (place_meeting(x + 4, y, obj_floor) && !place_meeting(x - 4, y, obj_floor))
                xVel = approach(xVel, -1, 0.1);
        }
        
        x += xVel;
        
        if (place_meeting(x, y, obj_floor))
        {
            if (!place_meeting(x, y - 8, obj_floor) || !place_meeting(x, y - 16, obj_floor))
            {
                repeat (16)
                {
                    if (place_meeting(x, y, obj_floor))
                        y--;
                    else
                        break;
                }
            }
            else if (!place_meeting(x, y + 8, obj_floor) || !place_meeting(x, y + 16, obj_floor))
            {
                repeat (16)
                {
                    if (place_meeting(x, y, obj_floor))
                        y++;
                    else
                        break;
                }
            }
            else
            {
                x = xprevious;
                
                repeat (abs(xVel))
                {
                    if (!place_meeting(x + sign(xVel), y, obj_floor))
                        x += sign(xVel);
                    else
                        break;
                }
            }
            
            xVel = 0;
        }
        
        y += yVel;
        
        if (place_meeting(x, y, obj_floor))
        {
            y = yprevious;
            
            repeat (abs(yVel))
            {
                if (!place_meeting(x, y + sign(yVel), obj_floor))
                    y += sign(yVel);
                else
                    break;
            }
            
            yVel = 0;
        }
        
        break;
    
    case 2:
        if (!sfxTrig)
        {
            scrSfx(sfx_charge01, 50);
            sfxTrig = true;
        }
        
        sprite_index = s10_GreatWhiteChompSide;
        moveCount--;
        yVel = 0;
        
        if (moveCount > 80)
        {
            xVel = 0;
            image_speed = 0.1;
        }
        else if (moveCount > 60)
        {
            xVel = lerp(-1, 1, faceLeft);
            image_speed = 0.3;
        }
        else if (moveCount > 40)
        {
            xVel = lerp(xVel, 0, 0.2);
        }
        else if (moveCount > 10 && shake == 0)
        {
            xVel = lerp(8, -8, faceLeft);
            image_speed = 0;
            image_index = 0;
        }
        else if (moveCount > 0)
        {
            xVel *= 0.5;
            image_speed = 0;
            image_index = 3;
        }
        else
        {
            moveCount = moveCountMax;
            state = 1;
            sprite_index = s10_GreatWhiteSwimSide;
            image_speed = 0.2;
        }
        
        x += xVel;
        
        if (place_meeting(x, y, obj_floor))
        {
            if (!place_meeting(x, y - 8, obj_floor) || !place_meeting(x, y - 12, obj_floor))
            {
                repeat (16)
                {
                    if (place_meeting(x, y, obj_floor))
                        y--;
                    else
                        break;
                }
            }
            else if (!place_meeting(x, y + 8, obj_floor) || !place_meeting(x, y + 12, obj_floor))
            {
                repeat (16)
                {
                    if (place_meeting(x, y, obj_floor))
                        y++;
                    else
                        break;
                }
            }
            else
            {
                x = xprevious;
                
                repeat (abs(xVel))
                {
                    if (!place_meeting(x + sign(xVel), y, obj_floor))
                        x += sign(xVel);
                    else
                        break;
                }
                
                if (moveCount < 40)
                {
                    shake = 5;
                    image_speed = 0;
                }
                
                xVel = 0;
            }
        }
        
        if (xVel == 0)
            image_speed = 0;
        
        y += yVel;
        
        if (place_meeting(x, y, obj_floor))
        {
            y = yprevious;
            
            repeat (abs(yVel))
            {
                if (!place_meeting(x, y + sign(yVel), obj_floor))
                    y += sign(yVel);
                else
                    break;
            }
            
            yVel = 0;
        }
        
        break;
    
    case 3:
        var target = o10_Player;
        speed = 0;
        
        if (moveCount == 100)
        {
            sprite_index = s10_GreatWhiteSwimSide;
            dashDir = ((round(point_direction(x, y, oPlayer.x, oPlayer.y) / 90) * 90) + scrChoose(90, -90, 180)) % 360;
            returnX = x;
            returnY = y;
            l = 0;
        }
        else if (moveCount > 70)
        {
            l = min(l + 0.1, 1);
            
            if (lengthdir_y(1, dashDir) != 0)
            {
                y = approach(y, max(camera_get_view_y(view_get_camera(0)) + 108 + lengthdir_y(172, dashDir), -64), 6 * l);
                
                if (y <= 64)
                {
                    if (yprevious > 64)
                    {
                        instance_create(x, y, o10_fxSplash);
                        instance_create(x + 16, y, o10_fxSplash);
                        instance_create(x - 16, y, o10_fxSplash);
                    }
                    
                    x = approach(x, target.x, 1);
                    l = min(l + 0.1, 1);
                }
            }
            else if (lengthdir_x(1, dashDir) != 0)
            {
                x = approach(x, camera_get_view_x(view_get_camera(0)) + 192 + lengthdir_x(256, dashDir), 6 * l);
            }
            
            if (y != max(-64, camera_get_view_y(view_get_camera(0)) + 108 + lengthdir_y(172, dashDir)) && x != (camera_get_view_x(view_get_camera(0)) + 192 + lengthdir_x(256, dashDir)))
                moveCount = 90;
            
            image_angle = 0;
            
            if (dashDir == 90 && y < 64)
                image_angle = -90 * sign(faceLeft - 0.5);
        }
        else if (moveCount == 70)
        {
            l = 0;
            
            if (lengthdir_y(1, dashDir) != 0)
            {
                if (y > 64 || !scrOnScreenEx(24))
                    x = target.x;
            }
            else
            {
                y = target.y;
            }
        }
        else if (moveCount > 40)
        {
            l += 0.1;
            
            if (lengthdir_y(1, dashDir) != 0)
                y = approach(y, (camera_get_view_y(view_get_camera(0)) + 108) - lengthdir_y(172, dashDir), 8);
            else if (lengthdir_x(1, dashDir) != 0)
                x = approach(x, (camera_get_view_x(view_get_camera(0)) + 192) - lengthdir_x(256, dashDir), 8);
            
            sprite_index = s10_GreatWhiteChompSide;
            image_speed = 0.4;
            image_angle = 0;
            
            if (!place_meeting(x, y, obj_floor) && collision_line(x, y, target.x, target.y, obj_floor, true, false) == -4)
            {
                if (point_distance(x, y, target.x, target.y) < point_distance(returnX, returnY, target.x, target.y))
                {
                    returnX = x;
                    returnY = y;
                }
            }
            
            if (dashDir == 0)
            {
                faceLeft = true;
                image_angle = 0;
            }
            
            if (dashDir == 90)
                image_angle = 90 * sign(faceLeft - 0.5);
            
            if (dashDir == 180)
            {
                faceLeft = false;
                image_angle = 0;
            }
            
            if (dashDir == 270)
                image_angle = -90 * sign(faceLeft - 0.5);
            
            if (scrOnScreenEx(32))
                moveCount = moveCountMax * 0.5;
        }
        else if (moveCount > 20)
        {
            image_angle = 0;
            sprite_index = s10_GreatWhiteSwimSide;
            
            if (lengthdir_y(1, dashDir) != 0)
            {
                y = approach(y, returnY, 3);
                x = returnX;
            }
            else if (lengthdir_x(1, dashDir) != 0)
            {
                x = approach(x, returnX, 3);
                y = returnY;
            }
            
            if (x != returnX || y != returnY)
                moveCount = 30;
            
            if (dashDir == 0)
                faceLeft = false;
            
            if (dashDir == 180)
                faceLeft = true;
        }
        
        moveCount--;
        
        if (moveCount == 0)
        {
            x = returnX;
            y = returnY;
            moveCount = moveCountMax;
            state = 1;
            image_speed = 0.2;
        }
        
        break;
}

if (state == 1)
{
    pilotCount++;
    
    if ((pilotCount % 60) == 0)
    {
        if (pilotShotsMax < floor(clamp(((hpMax - hp) / hpMax) * 5, 0, 5)))
        {
            pilotShotsMax++;
        }
        else if (pilotShotsMax > 0)
        {
            pilotShots = scrIRandom(max(pilotShotsMax - 1, 0));
            pilotFriendLaunched[pilotShots] = max(pilotFriendLaunched[pilotShots], 1);
        }
    }
    
    if (pilotCount >= 360)
        pilotCount = 0;
}

for (var i = 0; i < pilotShotsMax; i++)
{
    if (!instance_exists(pilotFriend[i]))
    {
        pilotFriendLaunched[i] = 0;
        
        if (pilotFriendLaunched[i] == 0 && pilotCount == 0)
        {
            pilotFriend[i] = instance_create(x, y, o10__EnemyCollide);
            
            with (pilotFriend[i])
            {
                visible = true;
                sprite_index = s10_PilotFish;
                image_speed = 0.2;
                image_xscale = other.image_xscale;
                alarm[0] = 100;
                wallDestroy = false;
                shotDestroy = true;
            }
        }
    }
    else if (pilotFriendLaunched[i] == 0)
    {
        with (pilotFriend[i])
        {
            alarm[0] = 100;
            x = lerp(x, other.x + lengthdir_x(32, (i * (360 / other.pilotShotsMax)) + other.pilotCount), 0.25);
            y = lerp(y, other.y + lengthdir_y(32, (i * (360 / other.pilotShotsMax)) + other.pilotCount), 0.25);
            image_xscale = other.image_xscale;
            image_angle = other.image_angle;
        }
    }
    else
    {
        pilotFriendLaunched[i] += 1;
        
        if (pilotFriendLaunched[i] > 40)
        {
            with (pilotFriend[i])
            {
                x += clamp((other.pilotFriendLaunched[i] - 40) * image_xscale * 0.4, -4, 4);
                
                if (instance_exists(oPlayer))
                    y = clamp(lerp(y, oPlayer.y + lengthdir_y(16, (i * 72) + (other.pilotCount * 10)), 0.05), y - 1.5, y + 1.5);
                
                if (alarm[0] < 20)
                    visible = alarm[0] % 2;
            }
        }
    }
}
