if (o10_Game.spawnBosses)
    exit;

event_inherited();

if (global.textboxExists || invincibility < 0 || dying > 0)
{
    speed = 0;
    exit;
}

if (global.g10_playerIsDead)
{
    state = 0;
    speed = 0;
}

if (state > 0 && state < 4)
{
    if (shotCount > 0)
    {
        shotCount -= 1;
    }
    else
    {
        scrSfx(sfx_shot11, 40);
        
        if (faceLeft)
            tx = -32;
        else
            tx = 32;
        
        if (instance_exists(oPlayer))
            scrCreateBulletRing(o10__EnemyShot, x, y, 90, 8, 1);
        
        shotCount = shotCountMax;
    }
}

switch (state)
{
    case 0:
        speed = 0;
        sprite_index = s10_AlienStatue;
        
        if (warningTime > 0)
        {
            warningTime++;
            x = xstart + sign(((warningTime div 4) % 2) - 0.5);
            
            if (warningTime > 120)
            {
                o10_Game.boss = id;
                o10_Game.bossCount = 480;
                state = 1;
                warningRange = 2;
                scr10_DrPopup(warningTextSpotted2, UnknownEnum.Value_4, -1, true);
            }
            
            break;
        }
        
        if (scrOnScreenEx(128) && warningRange == 0)
        {
            scr10_DrPopup(warningTextNear, UnknownEnum.Value_9, -1, false);
            warningRange = 1;
        }
        else if (!scrOnScreenEx(64) && warningRange == 2)
        {
            scr10_DrPopup(warningTextSafe, UnknownEnum.Value_6, -1, false);
            warningRange = -1;
        }
        
        if (scrOnScreenEx(-32))
        {
            if (warningRange == 1)
            {
                scr10_DrPopup(warningTextOnScreen1, UnknownEnum.Value_3, -1, false);
                scr10_DrPopup(warningTextOnScreen2, UnknownEnum.Value_3, -1, false);
            }
            
            warningRange = 2;
        }
        
        if (scrDistToPlayer() < 96 || hp < o10_Game.alienHP)
        {
            warningTime += 1;
            scr10_DrPopup(warningTextSpotted1, UnknownEnum.Value_4, -1, true);
        }
        
        break;
    
    case 1:
        direction = scrIRandomRange(1, 360);
        speed = 2;
        state = 2;
        moveCountMax = max(ceil(hp / hpMax) * 200, 30);
        sprite_index = s10_Alien;
        targetX = x;
        targetY = y;
        laserDir = scrChoose(0, 1);
        break;
    
    case 2:
        speed = lerp(0, 2, clamp(moveCount / moveCountMax, 0, 1));
        direction += rotateDir;
        
        if (moveCount-- <= 0)
        {
            moveCount = 60;
            
            if (hp > (hpMax * 0.25))
                state = scrChoose(5, 6);
            else
                state = scrChoose(4, 5, 5, 6, 6, 6);
            
            if (scrDistToPlayer() > 120 || !scrOnScreenEx(-32))
                state = 4;
            
            warpTime = 0;
            miscCount = 0;
            sfxTrig = false;
            
            if (state == 6)
            {
                if (instance_exists(oPlayer))
                {
                    targetX = oPlayer.x;
                    targetY = oPlayer.y;
                    laserDir = scrChoose(0, 1);
                }
            }
        }
        
        break;
    
    case 3:
        if (moveCount-- <= 0)
        {
            rotateDir = scrRandomRange(-5, 5);
            moveCount = moveCountMax + scrIRandom(moveCountMax);
            direction = scrIRandomRange(1, 360);
            
            if (place_meeting(x, y + lengthdir_y(2, direction), obj_floor) && place_meeting(x, y - lengthdir_y(2, direction), obj_floor))
                direction = scrChoose(0, 180);
            else if (place_meeting(x + lengthdir_x(2, direction), y, obj_floor) && place_meeting(x - lengthdir_x(2, direction), y, obj_floor))
                direction = scrChoose(90, 270);
            
            speed = 2;
            state = 2;
        }
        
        break;
    
    case 4:
        if (!sfxTrig)
        {
            scrSfx(sfx_elec01, 45);
            sfxTrig = true;
        }
        
        var _dist = 10000;
        
        if (warpTime == 46)
        {
            var _posx = x;
            var _posy = y;
            var xx = ((o10_Player.x div 16) * 16) - 96;
            
            while (xx < (((o10_Player.x div 16) * 16) + 96))
            {
                var yy = ((o10_Player.y div 16) * 16) - 96;
                
                while (yy < (((o10_Player.y div 16) * 16) + 96))
                {
                    if (!place_meeting(xx, yy, obj_floor) && !place_meeting(xx, yy, o10_Player))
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
        
        if (warpTime == 48)
        {
            x = warptoX;
            y = warptoY;
        }
        
        if (warpTime == 96)
        {
            warpTime = 0;
            state = 3;
            moveCount = moveCountMax;
        }
        
        break;
    
    case 5:
        if (!sfxTrig)
        {
            scrSfx(sfx_special02, 60);
            sfxTrig = true;
        }
        
        moveCount++;
        miscCount = lerp(miscCount, 1, 0.02);
        
        if (miscCount >= 0.9)
            miscCount = 1.5 + lengthdir_x(0.5, moveCount * 3);
        
        var _timeScale = 3;
        
        for (var i = -8; i < 8; i++)
        {
            if (i == 0 || ((moveCount + i) % _timeScale) > 0)
                continue;
            
            with (instance_create(x + lengthdir_x(((i * 8) + (16 * sign(i))) * miscCount, ((x + y + min(moveCount, 320)) * 1.5) - (8 * abs(i))), y + lengthdir_y(((i * 8) + (8 * sign(i))) * miscCount, ((x + y + min(moveCount, 320)) * 1.5 * 1.5) - (8 * abs(i))) + 6, o10__EnemyCollide))
            {
                sprite_index = s10_AlienOrb;
                image_speed = 0.5;
                image_index = scrIRandomRange(1, 2);
                visible = true;
                alarm[0] = max(1, _timeScale - 1);
                wallDestroy = false;
                image_speed = 0;
                image_index = other.moveCount >= 320;
                direction = (other.moveCount * 1.5) - (8 * abs(i));
                speed = 1;
            }
        }
        
        if (moveCount == 360)
        {
            for (var i = -8; i < 8; i++)
            {
                with (instance_create(x + lengthdir_x(((i * 8) + (16 * sign(i))) * miscCount, ((x + y + min(moveCount, 320)) * 1.5) - (8 * abs(i))), y + lengthdir_y(((i * 8) + (8 * sign(i))) * miscCount, ((x + y + min(moveCount, 320)) * 1.5 * 1.5) - (8 * abs(i))) + 6, o10__EnemyCollide))
                {
                    sprite_index = s10_AlienOrb;
                    image_index = scrIRandomRange(1, 2);
                    image_speed = 0.5;
                    direction = point_direction(x, y, o10_Player.x, o10_Player.y);
                    visible = true;
                    wallDestroy = false;
                    alarm[0] = 60;
                    speed = 2;
                }
            }
        }
        
        if (moveCount > 360)
        {
            moveCount = moveCountMax;
            state = 1;
        }
        
        break;
    
    case 6:
        if (moveCount == 30)
            scrSfx(sfx_magic02, 65);
        
        moveCount--;
        
        if (moveCount < 30)
        {
            with (instance_create(targetX, targetY, o10__EnemyCollide))
            {
                sprite_index = s10_AlienOrb;
                image_speed = 0;
                
                if (other.laserDir == 1)
                {
                    image_yscale = 100;
                    image_xscale = 0.5 + (other.moveCount / 30);
                }
                else
                {
                    image_xscale = 100;
                    image_yscale = 0.5 + (other.moveCount / 30);
                }
                
                damage = 1000;
                wallDestroy = false;
                alarm[0] = 5;
            }
        }
        
        if (moveCount <= 0)
        {
            moveCount = moveCountMax;
            state = 1;
        }
        
        break;
}

if (state != 5)
{
    with (o10__EnemyCollide)
    {
        if (sprite_index == s10_AlienOrb && alarm[0] < 20 && image_speed > 0)
            visible = !visible;
    }
}

if (place_meeting(x + hspeed, y, obj_floor))
{
    x = xprevious;
    
    repeat (abs(hspeed))
    {
        if (!place_meeting(x + sign(hspeed), y, obj_floor))
            x += sign(hspeed);
        else
            break;
    }
    
    hspeed = -hspeed;
}

if (place_meeting(x, y + vspeed, obj_floor))
{
    y = yprevious;
    
    repeat (abs(vspeed))
    {
        if (!place_meeting(x, y + sign(vspeed), obj_floor))
            y += sign(vspeed);
        else
            break;
    }
    
    vspeed = -vspeed;
}

enum UnknownEnum
{
    Value_3 = 3,
    Value_4,
    Value_6 = 6,
    Value_9 = 9
}
