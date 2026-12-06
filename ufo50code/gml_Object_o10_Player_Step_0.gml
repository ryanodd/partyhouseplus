if (!instance_exists(o10_Game))
    exit;

if (blink > 0)
    blink -= 1;
else if (wallBlink > 0)
    wallBlink -= 1;
else
    blinkToggle = true;

if (hurt > 0)
    hurt -= 1;

var _noclip_mode = false;

if (!_noclip_mode)
{
    if (!place_meeting(x, y, o10_ChainBlockMake) && !place_meeting(x, y, obj_floor))
    {
        lastSafeX = x;
        lastSafeY = y;
    }
    else if (place_meeting(x, y, obj_floor))
    {
        x = lastSafeX;
        y = lastSafeY;
    }
}

if (o10_Game.state == -100 || o10_Game.state == -99 || state > 100)
    exit;

if (o10_Game.state == 2 || o10_Game.state >= 100 || global.textboxExists || global.g10_bosslightExists || instance_exists(oTransition))
{
    canShoot = false;
    skipFrame = 2;
    exit;
}

if (skipFrame != 0)
{
    skipFrame = max(skipFrame - 1, 0);
    
    if (skipFrame == 0 && o10_Game.state != 2)
    {
        if (room == rm10_SubHunt && place_meeting(x, y, o10_Base) && state == 0)
        {
            o10_Game.carryCurr = 0;
            o10_Game.currFuel = o10_Game.fuelMax;
            o10_Game.carry = [];
            
            with (o10_Egg)
            {
                if (collected == 1)
                    instance_destroy();
            }
            
            with (o10_DepthCharge)
            {
                if (collected == 1)
                    instance_destroy();
            }
            
            var _addChargeCount = 0;
            
            if (o10_Game.itemEquip[0] == UnknownEnum.Value_6 || o10_Game.itemEquip[1] == UnknownEnum.Value_6 || o10_Game.itemEquip[2] == UnknownEnum.Value_6 || o10_Game.itemEquip[3] == UnknownEnum.Value_6)
                _addChargeCount = 2;
            
            repeat (_addChargeCount)
            {
                var _x = x;
                var _y = y;
                array_push(o10_Game.carry, 
                {
                    item_type: UnknownEnum.Value_13,
                    item_id: -1,
                    x: _x,
                    y: _y
                });
            }
            
            if (array_length(o10_Game.eggTempArea) > 0)
            {
                array_copy(o10_Game.carry, array_length(o10_Game.carry), o10_Game.eggTempArea, 0, array_length(o10_Game.eggTempArea));
                
                for (var i = 0; i < array_length(o10_Game.carry); i++)
                {
                    o10_Game.carry[i].x = x;
                    o10_Game.carry[i].y = y;
                }
            }
            
            o10_Game.eggTempArea = [];
        }
    }
    
    exit;
}
else if (skipFrame < 0)
{
    skipFrame = min(skipFrame + 1, 0);
}

if (global.g10_bosslightExists)
    y = clamp(y, 24, room_height - 24);

if (state == -99 || hurt > 0 || wallBlink > 0)
{
    if (instance_place(x + xVel, y, obj_floor))
        xVel = 0;
    
    if (instance_place(x, y + yVel, obj_floor))
        yVel = 0;
    
    if ((hurt % 2) == 0 || (wallBlink % 2) == 0)
        drawAngle = 0;
    
    if (o10_Game.currArmor > 0)
        sprite_index = s10_PlayerArmorHurt;
    else
        sprite_index = s10_PlayerHurt;
    
    if (state == -99)
    {
        var i = 0;
        var _count = array_length(o10_Game.carry);
        
        while (i < _count)
        {
            var _item = o10_Game.carry[i];
            
            if ((deadCount - 60) == ((i + 1) * 30))
            {
                var v = 0;
                
                while (v < 360)
                {
                    with (instance_create(_item.x + lengthdir_x(8, v), _item.y + lengthdir_y(8, v), o10_fxBubbleSmall))
                    {
                        speed = 1 + scrIRandom(2);
                        friction = 0.1;
                        life = 10 + scrIRandom(4);
                    }
                    
                    v += (20 + scrIRandom(20));
                }
            }
            
            i++;
        }
        
        if (o10_Game.deathEnding && deadCount < ((array_length(o10_Game.carry) + 2) * 30))
            deadCount = (ceil(deadCount / 5) * 5) + 5;
        else
            deadCount++;
    }
    
    x += xVel;
    y += yVel;
    xVel *= 0.9;
    yVel *= 0.9;
    exit;
}
else if (!dashing)
{
    drawAngle -= clamp(angle_difference(drawAngle, 0), -10, 10);
}

if (o10_Game.currArmor > 0)
    sprite_index = s10_PlayerArmor;
else
    sprite_index = s10_Player;

var _jump = false;

if (atSurface)
{
    if (!instance_place(x, y, o10_bgSurface))
    {
        atSurface = false;
        
        if (yVel > 0)
            yVel *= 0.5;
    }
}

if (room == rm10_SubHunt)
{
    y = max(y, 16);
    
    if (y < 58)
    {
        _jump = true;
        scrInputClear();
        xVel = clamp(xVel, -2, 2);
        yVel += 0.25;
        dashing = false;
        dashTime = 0;
        var _dir = point_direction(x, y, x + xVel, y + yVel);
        image_index = 0;
        drawAngle -= (angle_difference(drawAngle, _dir) / 2);
    }
}

if (!_jump)
    scrGetInput(0);

accelerate = false;

if (!instance_exists(o10_Game))
    exit;

if (dashing)
{
    image_speed = 0.5;
    missileDelay = missileDelayMax;
    
    if (instance_number(o10_fxBubbleSmall) < 8)
    {
        with (instance_create(x + scrIRandomRange(-4, 4), y + scrIRandomRange(-4, 4), o10_fxBubbleSmall))
            life = 20 + scrIRandom(20);
    }
    
    if (o10_Game.boostSys)
    {
        if (fire2 && dashTime >= 15)
        {
            image_speed = 0;
            image_index = 0;
            dashTime--;
            
            if (dashTime < 15)
                dashTime = 20;
            
            o10_Game.currFuel -= 2;
            event_user(1);
            var _dir = point_direction(x, y, x + xVel, y + yVel);
            xVel = approach(xVel, lengthdir_x(min(2 + o10_Game.drillSys, dashTime), _dir), 0.2);
            yVel = approach(yVel, lengthdir_y(min(2 + o10_Game.drillSys, dashTime), _dir), 0.2);
            
            if (holdUp)
            {
                yVel = approach(yVel, -3, 1);
                accelerate = true;
                _dir -= (angle_difference(_dir, 90) * 0.5);
            }
            
            if (holdDown)
            {
                yVel = approach(yVel, 3, 1);
                accelerate = true;
                _dir -= (angle_difference(_dir, 270) * 0.5);
            }
            
            if (holdLeft)
            {
                xVel = approach(xVel, -3, 1);
                accelerate = true;
                _dir -= (angle_difference(_dir, 180) * 0.5);
            }
            else if (holdRight)
            {
                xVel = approach(xVel, 3, 1);
                accelerate = true;
                _dir -= (angle_difference(_dir, 0) * 0.5);
            }
            
            drawAngle = _dir;
            
            if (drawAngle > 90 && drawAngle < 270)
                faceLeft = true;
            else if (drawAngle < 90 || drawAngle > 270)
                faceLeft = false;
        }
        else
        {
            var _dir = point_direction(x, y, x + xVel, y + yVel);
            dashTime--;
            xVel = lengthdir_x(min(5, dashTime), _dir);
            yVel = lengthdir_y(min(5, dashTime), _dir);
        }
    }
    else
    {
        dashTime--;
        var _dir = point_direction(x, y, x + xVel, y + yVel);
        xVel = lengthdir_x(min(5, dashTime), _dir);
        yVel = lengthdir_y(min(5, dashTime), _dir);
        drawAngle = _dir;
    }
    
    if (dashTime == 0)
    {
        dashing = false;
        drawAngle = 0;
        dashTime = -30;
    }
    
    if (o10_Game.drillSys)
    {
        var sfxTrig = 0;
        
        repeat (4)
        {
            with (instance_place(x + xVel, y, o10__WallCrack))
            {
                instance_create(x + 8, y + 8, oFX_CloudPuff);
                instance_destroy();
                sfxTrig = 1;
            }
            
            with (instance_place(x, y + yVel, o10__WallCrack))
            {
                instance_create(x + 8, y + 8, oFX_CloudPuff);
                instance_destroy();
                sfxTrig = 1;
            }
            
            with (instance_place(x + xVel, y + yVel, o10__WallCrack))
            {
                instance_create(x + 8, y + 8, oFX_CloudPuff);
                instance_destroy();
                sfxTrig = 1;
            }
            
            with (instance_place(x + xVel, y, o10_KelpGrowth))
            {
                if (!place_meeting(x, y, obj_floor))
                {
                    instance_destroy();
                    sfxTrig = 2;
                }
            }
            
            with (instance_place(x, y + yVel, o10_KelpGrowth))
            {
                if (!place_meeting(x, y, obj_floor))
                {
                    instance_destroy();
                    sfxTrig = 2;
                }
            }
            
            with (instance_place(x + xVel, y + yVel, o10_KelpGrowth))
            {
                if (!place_meeting(x, y, obj_floor))
                {
                    instance_destroy();
                    sfxTrig = 2;
                }
            }
        }
        
        if (sfxTrig != 0)
        {
            if (sfxTrig == 1)
                scrSfx(sfx_crack00, 5);
            else
                scrSfx(sfx_sand00, 5);
            
            with (o10__Item)
                set_depth();
            
            instance_create(x + scrIRandomRange(-4, 4), y + scrIRandomRange(-4, 4), oFX_CloudPuff);
            dashTime = max(dashTime, 10);
        }
    }
}
else if (state == 0)
{
    if (dashTime < 0)
        dashTime++;
    
    if (holdUp)
    {
        yVel = approach(yVel, -speedMax, acc);
        accelerate = true;
    }
    else if (holdDown)
    {
        yVel = approach(yVel, speedMax, acc);
        accelerate = true;
    }
    else
    {
        yVel = approach(yVel, 0, acc * 0.5);
    }
    
    if (holdLeft)
    {
        if (!fire1)
            faceLeft = true;
        
        xVel = approach(xVel, -speedMax, acc);
        accelerate = true;
    }
    else if (holdRight)
    {
        if (!fire1)
            faceLeft = false;
        
        xVel = approach(xVel, speedMax, acc);
        accelerate = true;
    }
    else
    {
        xVel = approach(xVel, 0, acc * 0.5);
    }
    
    if (accelerate)
        image_speed = 0.2;
    else
        image_speed = 0.05;
    
    if (!accelerate && !_jump)
    {
        xVel = approach(xVel, 0, dec);
        yVel = approach(yVel, 0, dec);
    }
    
    if (fire2pressed && (holdRight || holdLeft || holdUp || holdDown) && dashTime == 0)
    {
        scrSfx(sfx_dash01, 25, false, false);
        o10_Game.currFuel -= 100;
        
        if (o10_Game.currFuel < 1 && o10_Game.fuelTanks <= 1)
            global.g10_playerIsDead = true;
        
        dashing = true;
        dashTime = 20;
        
        with (o10_fxBubbleSmall)
            instance_destroy();
        
        xVel = lengthdir_x(4, point_direction(0, 0, holdRight - holdLeft, holdDown - holdUp));
        yVel = lengthdir_y(4, point_direction(0, 0, holdRight - holdLeft, holdDown - holdUp));
        
        if (o10_Game.drillSys)
        {
            scrSfx(sfx_drill00, 25, false, false);
            var sfxTrig = 0;
            
            repeat (4)
            {
                with (instance_place(x + xVel, y, o10__WallCrack))
                {
                    sfxTrig = 1;
                    instance_create(x + 8, y + 8, oFX_CloudPuff);
                    instance_destroy();
                }
                
                with (instance_place(x, y + yVel, o10__WallCrack))
                {
                    sfxTrig = 1;
                    instance_create(x + 8, y + 8, oFX_CloudPuff);
                    instance_destroy();
                }
                
                with (instance_place(x + xVel, y + yVel, o10__WallCrack))
                {
                    sfxTrig = 1;
                    instance_create(x + 8, y + 8, oFX_CloudPuff);
                    instance_destroy();
                }
                
                with (instance_place(x + xVel, y, o10_KelpGrowth))
                {
                    if (!place_meeting(x, y, obj_floor))
                    {
                        sfxTrig = 2;
                        instance_destroy();
                    }
                }
                
                with (instance_place(x, y + yVel, o10_KelpGrowth))
                {
                    if (!place_meeting(x, y, obj_floor))
                    {
                        sfxTrig = 2;
                        instance_destroy();
                    }
                }
                
                with (instance_place(x + xVel, y + yVel, o10_KelpGrowth))
                {
                    if (!place_meeting(x, y, obj_floor))
                    {
                        sfxTrig = 2;
                        instance_destroy();
                    }
                }
            }
            
            if (sfxTrig != 0)
            {
                if (sfxTrig == 1)
                    scrSfx(sfx_crack00, 5);
                else
                    scrSfx(sfx_sand00, 5);
                
                with (o10__Item)
                    set_depth();
                
                dashTime = max(dashTime, 10);
            }
        }
    }
    else if (fire2 && !(holdRight || holdLeft || holdUp || holdDown) && array_length(o10_Game.carry) > 0)
    {
        if (dropCount >= 0)
            dropCount++;
        
        if (dropCount == 30)
            scrSfx(sfx_switch01, 30);
    }
    else
    {
        if (fire2released && dropCount > 30)
        {
            scrSfx(sfx_drop00, 30);
            toDrop = 0;
            event_user(2);
        }
        
        if (dropCount > 0)
            dropCount = 0;
    }
    
    if (dropCount < 0 && !fire2)
        dropCount++;
}

if (currSpeed > 1 && (sqr(xVel) + sqr(yVel)) > sqr(currSpeed))
{
    xVel *= sqrt(0.5);
    yVel *= sqrt(0.5);
}

var _dash_collision = false;
_noclip_mode = false;

if (!_noclip_mode)
{
    if (instance_place(x + xVel, y, obj_floor))
    {
        if (dashing)
        {
            xVel = -sign(xVel) * 2;
            _dash_collision = true;
        }
        else
        {
            xVel = 0;
        }
    }
    else if (instance_place(x, y + yVel, obj_floor))
    {
        if (dashing)
        {
            yVel = -sign(yVel) * 2;
            _dash_collision = true;
        }
        else
        {
            yVel = 0;
        }
    }
    else if (instance_place(x + xVel, y + yVel, obj_floor))
    {
        if (dashing)
        {
            yVel = -sign(yVel) * 2;
            xVel = -sign(xVel) * 2;
            _dash_collision = true;
        }
        else
        {
            xVel = 0;
            yVel = 0;
        }
    }
}

if (_dash_collision)
{
    scrSfx(sfx_bonk04, 30, false, false);
    wallBlink = 15;
    dashing = false;
    dashTime = 0;
    event_user(1);
}

x += xVel;
y += yVel;

if (abs(x - fuelPos_X) > 16 || abs(y - fuelPos_Y) > 16)
{
    fuelPos_X = x;
    fuelPos_Y = y;
    o10_Game.currFuel -= 12;
    event_user(1);
}

if (false && o10_Game.debugOn)
{
    o10_Game.fuelTanks = o10_Game.fuelTanksMax;
    o10_Game.currFuel = o10_Game.fuelMax;
}

if (canShoot)
{
    var xscale;
    
    if (faceLeft)
        xscale = -1;
    else
        xscale = 1;
    
    if (fire1)
    {
        if (o10_Game.missileSys)
            missileDelay = max(missileDelay - 1, 0);
        
        if (firingDelay > 0)
        {
            firingDelay -= 1;
        }
        else if (!dashing)
        {
            with (o10_pOption)
            {
                if (optionType == 0 && followLerp == 1)
                    act = true;
            }
            
            var xShot = x;
            var _shotType = o10_PlayerShot;
            
            if (o10_Game.busterSys)
                _shotType = o10_pShotBuster;
            
            with (instance_create(xShot, y + 4, _shotType))
            {
                shotSpeed = -2;
                shotDir = 180 * other.faceLeft;
                image_angle = shotDir;
                depth = other.depth - 1;
                speed = 0;
                vspd = scrRandomRange(-1, 1);
                faceLeft = other.faceLeft;
                
                if (_shotType == o10_pShotBuster)
                {
                    life = 30 + max(0, floor(o10_Game.torpRange * 1.5));
                    damage = 5 + floor(o10_Game.torpRange / 2);
                    shotTurn = 1;
                }
                else
                {
                    life = 35 + max(0, floor(o10_Game.torpRange * 1.5));
                    damage = 3 + floor(o10_Game.torpRange / 2);
                    shotTurn = 2;
                }
                
                if (o10_Game.aimSys)
                    shotTurn += 2;
            }
            
            dashing = false;
            dashTime = 0;
            firingDelay = firingDelayMax;
        }
    }
    else
    {
        firingDelay = clamp(firingDelay - 1, 0, firingDelayMax * 0.5);
        
        if (missileDelay == 0 && fire1released)
        {
            if (o10_Game.missileSys)
            {
                scrSfx(sfx_shot13, 50, false, false);
                
                with (instance_create(x, y - 8, o10_pShotMissile))
                {
                    depth = other.depth + 1;
                    speed = 1;
                    facing = xscale;
                }
                
                yVel = max(yVel + 1, 2);
            }
            
            missileDelay = missileDelayMax;
        }
        else
        {
            missileDelay = min(missileDelay + 10, missileDelayMax);
        }
    }
}
else
{
    canShoot = true;
}

if (o10_Game.collectedEggs >= 5 && !instance_exists(o10_pOption))
{
    repeat (o10_Game.collectedEggs div 5)
    {
        with (instance_create(x, y, o10_pOption))
            optionType = ((o10_Game.collectedEggs div 5) + instance_number(o10_pOption) + 1) % 2;
    }
}

enum UnknownEnum
{
    Value_6 = 6,
    Value_13 = 13
}
