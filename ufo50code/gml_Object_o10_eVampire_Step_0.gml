if (o10_Game.spawnBosses)
    exit;

event_inherited();

if (global.textboxExists || invincibility < 0)
{
    x = xprevious;
    y = yprevious;
    exit;
}

bodyInShadow = !o10_Game.lightSys || point_distance(x, y, o10_Player.x, o10_Player.y) > 120;
var _disappear = frameNum * 5;

if (state == 0)
    frameNum %= 360;

if (_disappear > 720)
{
    frameNum = 0;
    x = returnX;
    y = returnY;
    
    if (state == 2)
        state = 1;
}
else if (_disappear == 360)
{
    if (state == 1)
    {
        if (!collision_line(x, y, o10_Player.x, o10_Player.y, obj_floor, 1, false) && !global.g10_playerIsDead)
            state = scrChoose(1, 2, 2);
        
        moveCount = point_direction(o10_Player.x, o10_Player.y, x, y);
    }
    
    canSeeBody = false;
}
else if (_disappear > 360)
{
    if (!canSeeBody)
        bodyInShadow = true;
}
else if (_disappear > 250)
{
    canSeeBody = !canSeeBody;
    bodyInShadow = true;
}
else if (_disappear > 60)
{
    canSeeBody = true;
}
else
{
    canSeeBody = !canSeeBody;
}

if (global.canDoShaders)
{
    if (bodyInShadow)
        image_blend = merge_color(image_blend, c_black, 0.05);
    else
        image_blend = merge_color(image_blend, c_white, 0.05);
}
else if (bodyInShadow)
{
    image_blend = c_black;
}
else
{
    image_blend = c_white;
}

frameNum += 0.15;

if (bump > 0 || stun > 0)
{
    bump = max(bump - 1, 0);
    stun = max(stun - 1, 0);
    speed *= 0.9;
    
    if (state == 2)
    {
        var _l = 64;
        
        repeat (20)
        {
            _l += 4;
            
            if (place_meeting(o10_Player.x + lengthdir_x(_l, moveCount), o10_Player.y + lengthdir_y(_l, moveCount), obj_floor))
                break;
        }
        
        x = lerp(x, o10_Player.x + lengthdir_x(_l, moveCount), 0.1);
        y = lerp(y, o10_Player.y + lengthdir_y(_l, moveCount), 0.1);
        canSeeBody = !canSeeBody;
        
        if (stun == 0)
            canSeeBody = true;
    }
    else
    {
        if (_disappear > 360)
            frameNum = 0;
        else
            frameNum = min(frameNum, 60);
        
        moveCount = moveCountMax;
    }
    
    if (instance_place(x + hspeed, y, obj_floor))
    {
        hspeed = 0;
        bump = 0;
        stun = 0;
    }
    
    if (instance_place(x, y + vspeed, obj_floor))
    {
        vspeed = 0;
        bump = 0;
        stun = 0;
    }
    
    exit;
}

if (dying)
{
    canSeeBody = true;
    speed = 0;
    exit;
}

switch (state)
{
    case 0:
        image_index = floor(frameNum % 4);
        y = ystart + lengthdir_x(10, frameNum * 10);
        x = xstart + lengthdir_y(10, frameNum * 5);
        
        if (scrDistToPlayer() < 96 && !collision_line(x, y, oPlayer.x, oPlayer.y, obj_floor, true, false))
            warningTime++;
        
        if (scrDistToPlayer() < 72)
        {
            warningTime++;
            canSeeBody = floor(frameNum / 0.15) % 2;
        }
        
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
        
        if (scrOnScreenEx(-32) && canSeeBody)
        {
            if (warningRange == 1)
            {
                scr10_DrPopup(warningTextOnScreen1, 4, -1, false);
                scr10_DrPopup(warningTextOnScreen2, 4, -1, false);
            }
            
            warningRange = 2;
        }
        
        if (warningTime > 120 || hp < o10_Game.vampireHP)
        {
            o10_Game.boss = id;
            o10_Game.bossCount = 480;
            scr10_DrPopup(warningTextSpotted, 5, -1, true);
            state = 1;
            warningRange = 2;
        }
        
        break;
    
    case 1:
        if (shotCount++ > shotCountMax)
        {
            tx = 0;
            
            if (instance_exists(oPlayer) && !global.g10_playerIsDead)
            {
                scrSfx(sfx_shot11, 40);
                var obj = instance_create(x + tx, y, o10__EnemyShot);
                obj.direction = point_direction(obj.x, obj.y, oPlayer.x, oPlayer.y);
                obj.speed = 2;
                
                for (var i = 0; i < 2; i++)
                {
                    obj = instance_create(x + tx + randSpace(16), y + randSpace(16), o10__EnemyShot);
                    obj.direction = point_direction(obj.x, obj.y, oPlayer.x + randSpace(16), oPlayer.y + randSpace(16));
                    obj.speed = 1;
                    obj.image_blend = c_black;
                }
            }
            
            shotCount = 0;
        }
        
        if (!global.g10_playerIsDead)
        {
            if (speed > 1 && (shotCount % max(20, hp div 4)) == 0)
            {
                for (var i = 0; i < 2; i++)
                {
                    var obj = instance_create(x + scrIRandomRange(16, -16), y + scrIRandomRange(16, -16), o10__EnemyShot);
                    obj.direction = direction;
                    obj.speed = 0.5;
                    obj.alarm[0] = (max(20, hp div 4) * 2) + scrIRandom(10);
                    obj.image_blend = c_black;
                }
            }
            
            if (hp < (hpMax * 0.95) && (shotCount % 100) == 0)
            {
                for (var i = 0; i < (4 - ceil(hp / 100)); i++)
                {
                    var obj = instance_create(x + scrIRandomRange(16, -16), y + scrIRandomRange(16, -16), o10__EnemyShot);
                    obj.direction = point_direction(obj.x, obj.y, oPlayer.x, oPlayer.y) + (scrIRandomRange(-10, 10) * i);
                    obj.speed = 0.5;
                    obj.alarm[0] = 200 + scrIRandom(20);
                }
            }
        }
        
        if (moveCount++ > 100 || place_meeting(x + lengthdir_x(4, direction), y + lengthdir_y(4, direction), obj_floor))
        {
            x = round(x / 16) * 16;
            y = round(y / 16) * 16;
            moveCount = max(moveCount, 100);
            speed = 0;
            var _angleDiff = -angle_difference(directionLast, round(point_direction(x, y, oPlayer.x, oPlayer.y) / 10) * 10);
            direction = (round(direction / 5) * 5) + (5 * sign(_angleDiff));
            
            if ((direction % 90) == 0 && !place_meeting(x + lengthdir_x(1, direction), y + lengthdir_y(1, direction), obj_floor))
                moveCount = 0;
        }
        else
        {
            speed = 1;
            
            if (abs(angle_difference(direction, point_direction(x, y, oPlayer.x, oPlayer.y))) < 45)
                speed += 0.5;
            else if (abs(angle_difference(direction, point_direction(x, y, oPlayer.x, oPlayer.y))) > 135)
                speed -= 0.5;
            
            direction = approach(direction, round(direction / 90) * 90, 3);
            directionLast = direction;
        }
        
        faceLeft = false;
        image_yscale = 1;
        image_angle = 0;
        
        switch (round(direction / 45) * 45)
        {
            case 0:
            case 360:
                image_index = 5 + floor(frameNum % 4);
                faceLeft = false;
                break;
            
            case 45:
                image_index = 4;
                faceLeft = false;
                break;
            
            case 90:
                image_index = floor(frameNum % 4);
                faceLeft = false;
                break;
            
            case 135:
                image_index = 4;
                faceLeft = true;
                break;
            
            case 180:
                image_index = 5 + floor(frameNum % 4);
                faceLeft = true;
                break;
            
            case 225:
                image_index = 4;
                faceLeft = true;
                image_yscale = -1;
                break;
            
            case 270:
                image_index = floor(frameNum % 4);
                faceLeft = true;
                image_yscale = -1;
                break;
            
            case 315:
                image_index = 4;
                faceLeft = false;
                image_yscale = -1;
                break;
            
            default:
                image_index = 0;
                break;
        }
        
        break;
    
    case 2:
        speed = 0;
        moveCount = (moveCount + 0.5) % 360;
        var _l = 32;
        
        repeat (20)
        {
            _l += 4;
            
            if (place_meeting(o10_Player.x + lengthdir_x(_l, moveCount), o10_Player.y + lengthdir_y(_l, moveCount), obj_floor))
                break;
        }
        
        x = lerp(x, o10_Player.x + lengthdir_x(_l, moveCount), lerp(0, 0.1, clamp((_disappear - 300) / 100, 0, 1)));
        y = lerp(y, o10_Player.y + lengthdir_y(_l, moveCount), lerp(0, 0.1, clamp((_disappear - 300) / 100, 0, 1)));
        
        if (!place_meeting(x, y, obj_floor))
        {
            returnX = x;
            returnY = y;
        }
        
        if (image_index > 3)
            image_index = approach(image_index, 0, 0.1);
        else
            image_index = floor(frameNum % 4);
        
        if (shotCount++ > (shotCountMax * max(0.4, hp / hpMax)))
        {
            tx = 0;
            
            if (instance_exists(oPlayer) && !global.g10_playerIsDead)
            {
                scrSfx(sfx_shot11, 40);
                var obj = instance_create(x + tx, y, o10__EnemyShot);
                obj.direction = point_direction(obj.x, obj.y, oPlayer.x, oPlayer.y);
                obj.speed = 2;
                
                for (var i = -1; i <= 1; i += 2)
                {
                    obj = instance_create(x, y, o10__EnemyShot);
                    obj.direction = point_direction(obj.x, obj.y, oPlayer.x, oPlayer.y) + (i * 45);
                    obj.speed = 1;
                    obj.image_blend = global.palette[29];
                }
            }
            
            shotCount = 0;
        }
        
        break;
}
