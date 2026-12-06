event_inherited();

if (global.textboxExists || invincibility < 0)
{
    speed = 0;
    exit;
}

if (state > 0)
{
    if (shotCount > 0)
    {
        shotCount -= 1;
    }
    else
    {
        if (faceLeft)
            tx = -24;
        else
            tx = 24;
        
        if (state == 1)
        {
            if (instance_exists(oPlayer))
            {
                scrSfx(sfx_shot11, 40);
                
                for (var i = -3; i < 3; i++)
                {
                    var obj = instance_create(x + tx, y + scrIRandomRange(-8, 8), o10__EnemyShot);
                    obj.direction = point_direction(obj.x, obj.y, oPlayer.x, oPlayer.y) + (i * 4);
                    obj.speed = 4;
                    obj.depth = depth + 1;
                    obj.friction = 0.05;
                }
            }
            
            shotCount = shotCountMax;
        }
        else
        {
            for (var i = -1; i <= 1; i += 2)
            {
                var _dir = (360 * (moveCount / 100) * i) + (180 * faceLeft);
                var obj = instance_create(x + lengthdir_x(18, _dir), y + lengthdir_y(18, _dir), o10__EnemyShot);
                obj.direction = _dir;
                obj.speed = 1;
                obj.depth = depth + 1;
                obj.friction = -0.1;
                obj.alarm[0] = 30;
            }
            
            shotCount = max(hp div 20, 5);
        }
    }
}

if (state == 0)
{
    speed = 0;
    
    if (scrOnScreenEx(128) && warningRange == 0 && o10_Game.nautilusHP > 0)
    {
        scr10_DrPopup(warningTextNear, UnknownEnum.Value_3, -1, false);
        warningRange = 1;
    }
    else if (!scrOnScreenEx(64) && warningRange == 2)
    {
        scr10_DrPopup(warningTextSafe, UnknownEnum.Value_7, -1, false);
        warningRange = -1;
    }
    else if (scrOnScreenEx(32) && (scrDistToPlayer() < 128 || y != ystart))
    {
        warningRange = 2;
        warningTime++;
        
        if (warningTime > 120)
        {
            if (!place_meeting(x, y, obj_floor))
            {
                o10_Game.boss = id;
                o10_Game.bossCount = 480;
                state = 1;
                scr10_DrPopup(warningTextOnScreen, UnknownEnum.Value_4, -1, false);
                warningRange = 2;
            }
            else if (o10_Player.y < ystart)
            {
                y -= 1;
            }
            else
            {
                y += 1;
            }
            
            moveCount = 100 + (y % 2);
        }
    }
    else
    {
        warningTime = 0;
        y = approach(y, ystart, 1);
        moveCount = 1;
    }
}
else if (state == 1)
{
    sprite_index = s10_Nautilus;
    
    if (instance_exists(oPlayer) && !place_meeting(x - 8, y, obj_floor) && !place_meeting(x + 8, y, obj_floor))
    {
        if (oPlayer.x < x)
            faceLeft = true;
        else
            faceLeft = false;
    }
    
    image_angle = 0;
    hspeed = approach(hspeed, lengthdir_x(1, current_time * 0.1), 0.5);
    
    if (vspeed == 0)
        vspeed = 1;
    else
        vspeed = approach(vspeed, sign(vspeed) + (sign(vspeed) * lengthdir_x(0.75, current_time * 0.2)), 0.1);
    
    if (abs(o10_Player.y - y) > 64)
        vspeed = approach(vspeed, sign(o10_Player.y - y), 0.2);
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        sfxTrig = false;
        state = scrChoose(1, 2, 2, 3);
        
        if (!scrOnScreenEx(-16))
            state = 3;
        
        if (state == 2)
            moveCount = 120;
        else
            moveCount = 200;
        
        shotCount = 20;
        savePosX = x;
        savePosY = y;
    }
}
else if (state == 2)
{
    if (moveCount == 100)
    {
        scrSfx(sfx_roll00, 50);
        sfxTrig = true;
    }
    
    sprite_index = s10_NautilusSpin;
    
    if (moveCount > 100)
    {
        speed = 0;
    }
    else if (moveCount == 100)
    {
        direction = point_direction(x, y, o10_Player.x, o10_Player.y);
        speed = 4;
    }
    else if ((moveCount % 2) == 0)
    {
        speed = approach(speed, 0, 0.05);
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 1;
        
        if (hp < (hpMax * 0.5))
            state = scrChoose(1, 2);
        
        if (state == 2)
        {
            moveCount = 100;
        }
        else
        {
            moveCount = 120;
            shotCount = shotCountMax;
        }
    }
}
else if (state == 3)
{
    sprite_index = s10_NautilusSpin;
    shotCount++;
    speed = 0;
    
    if (moveCount > 150)
    {
    }
    else if (moveCount > 100)
    {
        y = approach(y, o10_Player.y, 3);
        
        if (y != o10_Player.y)
            moveCount = max(moveCount, 120);
    }
    else if (moveCount > 50)
    {
        x = approach(x, o10_Player.x, 3);
        
        if (x != o10_Player.x)
            moveCount = max(moveCount, 70);
    }
    else if (moveCount > 25 && place_meeting(x, y, obj_floor))
    {
        x = approach(x, savePosX, 3);
        y = approach(y, savePosY, 3);
        
        if (x != savePosX || y != savePosY)
            moveCount = 50;
    }
    
    if (!place_meeting(x, y, obj_floor))
    {
        savePosX = x;
        savePosY = y;
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        moveCount = 200;
        state = 1;
    }
}

if (state != 3 && state != 0)
{
    if (place_meeting(x + sign(hspeed), y, obj_floor))
    {
        repeat (abs(hspeed))
        {
            if (!place_meeting(x + sign(hspeed), y, obj_floor))
                x += sign(hspeed);
            else
                break;
        }
        
        hspeed = -hspeed;
    }
    
    if (place_meeting(x, y + sign(vspeed), obj_floor))
    {
        repeat (abs(vspeed))
        {
            if (!place_meeting(x, y + sign(vspeed), obj_floor))
                y += sign(vspeed);
            else
                break;
        }
        
        vspeed = -vspeed;
    }
    
    if (place_meeting(x, y, obj_floor))
    {
        x = xprevious;
        y = yprevious;
    }
}

enum UnknownEnum
{
    Value_3 = 3,
    Value_4,
    Value_7 = 7
}
