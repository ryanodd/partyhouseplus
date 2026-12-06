if (active)
{
    scrGetInput(0);
    
    if (!inLobby)
    {
        global.g16_lvCurrTime++;
        global.g16_lvCurrTime = min(global.g16_lvCurrTime, 35999);
    }
}

xPrev = x;
yPrev = y;

if (tJitter != -1)
{
    if (tJitter-- <= 0)
    {
        tJitter = -1;
        xJitter = 0;
        yJitter = 0;
    }
}

if (goDir != 0)
{
    if ((inputDir == 0 && !holdRight) || (inputDir == 90 && !holdUp) || (inputDir == 180 && !holdLeft) || (inputDir == 270 && !holdDown))
        goDir = 0;
}

if (warpTime > 0)
    warpTime--;

if (fire2pressed)
    warpBuffer = true;

if (tShoot > 0)
    tShoot--;

if (fire1)
{
    if (tShoot == 0 && shotCount < 3 && instance_number(o16_TankShot) < 3 && instance_exists(tank))
    {
        with (o16_Mas)
            scrSfx(soundTankShot, 20);
        
        var shotOffset = 14;
        
        if ((dir % 90) != 0)
            shotOffset = 18;
        
        var xBull = tank.x + lengthdir_x(shotOffset, dir);
        var yBull = tank.y + lengthdir_y(shotOffset, dir);
        
        if (collision_rectangle(xBull - 6, yBull - 6, xBull + 6, yBull + 6, oBlockPar, 0, 0))
        {
            xBull = tank.x;
            yBull = tank.y;
        }
        
        var bullet = instance_create(xBull, yBull, o16_TankShot);
        bullet.direction = dir;
        
        if (dir == 0)
        {
            bullet.rot = 0;
            bullet.sprite_index = s16_TankShotC;
        }
        else if (dir == 45)
        {
            bullet.rot = 0;
            bullet.sprite_index = s16_TankShotD;
        }
        else if (dir == 90)
        {
            bullet.rot = 90;
            bullet.sprite_index = s16_TankShotC;
        }
        else if (dir == 135)
        {
            bullet.rot = 90;
            bullet.sprite_index = s16_TankShotD;
        }
        else if (dir == 180)
        {
            bullet.rot = 180;
            bullet.sprite_index = s16_TankShotC;
        }
        else if (dir == 225)
        {
            bullet.rot = 180;
            bullet.sprite_index = s16_TankShotD;
        }
        else if (dir == 270)
        {
            bullet.rot = 270;
            bullet.sprite_index = s16_TankShotC;
        }
        else
        {
            bullet.rot = 270;
            bullet.sprite_index = s16_TankShotD;
        }
        
        shotCount++;
        tShoot = 8;
    }
}
else
{
    tShoot = 0;
    shotCount = 0;
}

if (moveStep == 0)
{
    var _xBeneath = x + lengthdir_x(16, dir + 180);
    var _yBeneath = y + lengthdir_y(16, dir + 180);
    var magnet = instance_place(_xBeneath, _yBeneath, o16_Magnet);
    
    with (magnet)
    {
        if (state < 10)
        {
            t = 20;
            image_index = 1;
            state = 1;
        }
    }
    
    if (!warpBuffer || warpTime != 0)
    {
        if (goDir == 0)
        {
            if (holdLeft)
            {
                inputDir = 180;
                
                if (dir >= 45 && dir <= 135)
                    goDir = -1;
                else if (dir >= 225 && dir <= 315)
                    goDir = 1;
                else if (!instance_place(x, y - 16, oBlockD3) && !instance_place(x, y - 16, oBlockD4) && !instance_place(x - 16, y + 16, oBlockD3) && !instance_place(x + 16, y + 16, oBlockD4))
                    goDir = -1;
                else
                    goDir = 1;
            }
            else if (holdRight)
            {
                inputDir = 0;
                
                if (dir >= 45 && dir <= 135)
                    goDir = 1;
                else if (dir >= 225 && dir <= 315)
                    goDir = -1;
                else if (!instance_place(x, y - 16, oBlockD3) && !instance_place(x, y - 16, oBlockD4) && !instance_place(x - 16, y + 16, oBlockD3) && !instance_place(x + 16, y + 16, oBlockD4))
                    goDir = 1;
                else
                    goDir = -1;
            }
            else if (holdUp)
            {
                inputDir = 90;
                
                if (dir >= 135 && dir <= 225)
                    goDir = 1;
                else if (dir <= 45 || dir == 315)
                    goDir = -1;
                else if (!instance_place(x + 16, y + 16, oBlockD2) && !instance_place(x + 16, y - 16, oBlockD3) && !instance_place(x - 16, y, oBlockD2) && !instance_place(x - 16, y, oBlockD3))
                    goDir = 1;
                else
                    goDir = -1;
            }
            else if (holdDown)
            {
                inputDir = 270;
                
                if (dir >= 135 && dir <= 225)
                    goDir = -1;
                else if (dir <= 45 || dir == 315)
                    goDir = 1;
                else if (!instance_place(x + 16, y + 16, oBlockD2) && !instance_place(x + 16, y - 16, oBlockD3) && !instance_place(x - 16, y, oBlockD2) && !instance_place(x - 16, y, oBlockD3))
                    goDir = -1;
                else
                    goDir = 1;
            }
        }
        
        if (goDir != 0)
        {
            dir = scr16_Move(goDir, dir);
            moveStep = 1;
            tStep = 0;
        }
    }
    else
    {
        var _capsulePad = instance_place(x, y + 1, o16_CapsulePad);
        
        if (instance_exists(_capsulePad))
        {
            var _warpValid = false;
            
            with (_capsulePad)
            {
                if (state == STATE_IDLE)
                    _warpValid = true;
            }
            
            if (_warpValid)
            {
                muteBGM();
                
                with (o16_Mas)
                    scrSfx(soundCapsuleCloseA, 80);
                
                with (o16_CapsulePad)
                {
                    t = 0;
                    state = STATE_INACTIVE;
                }
                
                with (o16_Switch)
                    state = 99;
                
                with (o16_SwitchDoor)
                    state = 99;
                
                active = false;
                warpBuffer = false;
                scrInputClear();
                
                with (_capsulePad)
                {
                    coffeeCollect = other.coffeeCollect;
                    t = 100;
                    state = STATE_CLOSE_1;
                }
                
                exit;
            }
        }
        
        scrFX(s16_FxWarp, 1/3, x, y);
        
        with (o16_ShockBlock)
            flip = true;
        
        if ((dir % 90) == 0)
        {
            for (var i = -1; i < 2; i += 2)
            {
                xws = x + 8 + lengthdir_x(16, dir + (90 * i));
                yws = y + 8 + lengthdir_y(16, dir + (90 * i));
                var wshot = instance_create(xws, yws, o16_TankShotWarp);
                wshot.face = -i;
                wshot.rot = dir - 90;
            }
        }
        else
        {
            for (var i = -1; i < 2; i += 2)
            {
                if (i == 1)
                {
                    if (dir == 45)
                    {
                        xws = x;
                        yws = y - 8;
                    }
                    else if (dir == 135)
                    {
                        xws = x - 8;
                        yws = y + 16;
                    }
                    else if (dir == 225)
                    {
                        xws = x + 16;
                        yws = y + 24;
                    }
                    else
                    {
                        xws = x + 24;
                        yws = y;
                    }
                }
                else if (dir == 45)
                {
                    xws = x + 24;
                    yws = y + 16;
                }
                else if (dir == 135)
                {
                    xws = x + 16;
                    yws = y - 8;
                }
                else if (dir == 225)
                {
                    xws = x - 8;
                    yws = y;
                }
                else
                {
                    xws = x;
                    yws = y + 24;
                }
                
                var wshot = instance_create(xws, yws, o16_TankShotWarp);
                wshot.face = -i;
                wshot.image_index = 3;
                wshot.rot = dir - 90 - (45 * i);
            }
        }
        
        if (instance_exists(magnet) && (dir % 90) == 0)
        {
            with (o16_Mas)
                scrSfx(soundMagnet, 25);
            
            tJitter = 5;
            
            if (dir == 0)
                xJitter = 2;
            
            if (dir == 90)
                yJitter = -2;
            
            if (dir == 180)
                xJitter = -2;
            
            if (dir == 270)
                yJitter = 2;
            
            magnet.image_index = 2;
            magnet.state = 10;
        }
        else
        {
            with (o16_Mas)
                scrSfx(soundTankWarp, 25);
            
            var _xview = camera_get_view_x(view_get_camera(0));
            var _yview = camera_get_view_y(view_get_camera(0));
            var connect = false;
            var wsafe = 0;
            
            if ((dir % 90) != 0)
            {
                var xTest2, yTest2;
                
                if (dir == 45)
                {
                    xTest2 = 16;
                    yTest2 = -16;
                }
                else if (dir == 135)
                {
                    xTest2 = -16;
                    yTest2 = -16;
                }
                else if (dir == 225)
                {
                    xTest2 = -16;
                    yTest2 = 16;
                }
                else
                {
                    xTest2 = 16;
                    yTest2 = 16;
                }
                
                var xTest = x + xTest2;
                var yTest = y + yTest2;
                
                while (!instance_place(xTest, yTest, oBlockPar) && !instance_place(xTest + lengthdir_x(16, dir + 45), yTest + lengthdir_y(16, dir + 45), oBlockPar) && !instance_place(xTest + lengthdir_x(16, dir - 45), yTest + lengthdir_y(16, dir - 45), oBlockPar))
                {
                    var fx = scrFX(s16_FxWarp, 1/3, xTest, yTest);
                    
                    if (die == 1)
                    {
                        fx.sprite_index = sFX_ExplosionSmall;
                        fx.image_speed = 0.5;
                        fx.x += 8;
                        fx.y += 8;
                    }
                    
                    scr16_WarpStep(xTest, yTest);
                    
                    if (tele[0] != 0)
                    {
                        xTest = tele[0];
                        yTest = tele[1];
                        tele[0] = 0;
                        tele[1] = 0;
                    }
                    
                    if ((dir % 90) == 0)
                    {
                        x = xTest;
                        y = yTest;
                        break;
                    }
                    else
                    {
                        xTest += xTest2;
                        yTest += yTest2;
                    }
                    
                    if (!inLobby)
                    {
                        if (global.g16_camera_mode == UnknownEnum.Value_1)
                        {
                            if (yTest < _yview || yTest > (_yview + 216))
                            {
                                die = 1;
                                break;
                            }
                        }
                        else if (global.g16_camera_mode == UnknownEnum.Value_2)
                        {
                            if (xTest < _xview || xTest > ((_xview + 384) - 8))
                            {
                                die = 1;
                                break;
                            }
                        }
                    }
                    
                    if (wsafe++ >= 100)
                    {
                        die = 1;
                        break;
                    }
                }
                
                if ((dir % 90) != 0)
                {
                    connect = true;
                    x = xTest;
                    y = yTest;
                    scrFX(s16_FxWarp, 1/3, xTest, yTest);
                    diag = instance_place(x, y, oBlockDPar);
                    
                    if (!instance_exists(diag))
                    {
                        if (place_meeting(x + 1, y, oBlockPar))
                            dir = 180;
                        else if (place_meeting(x, y - 1, oBlockPar))
                            dir = 270;
                        else if (place_meeting(x - 1, y, oBlockPar))
                            dir = 0;
                        else
                            dir = 90;
                    }
                    else if (instance_place(x, y, oBlockD1))
                    {
                        dir = 135;
                    }
                    else if (instance_place(x, y, oBlockD2))
                    {
                        dir = 45;
                    }
                    else if (instance_place(x, y, oBlockD3))
                    {
                        dir = 315;
                    }
                    else
                    {
                        dir = 225;
                    }
                }
            }
            
            if ((dir % 90) == 0 && !connect)
            {
                var xTest = x + lengthdir_x(16, dir);
                var yTest = y + lengthdir_y(16, dir);
                
                while (!instance_place(xTest, yTest, oBlockPar) || (dir == 90 && instance_place(xTest, yTest, o16_SoftplatA)) || (dir == 270 && instance_place(xTest, yTest, o16_SoftplatB)))
                {
                    scr16_WarpStep(xTest, yTest);
                    
                    if (tele[0] != 0)
                    {
                        xTest = tele[0];
                        yTest = tele[1];
                        tele[0] = 0;
                        tele[1] = 0;
                    }
                    
                    xTest += lengthdir_x(16, dir);
                    yTest += lengthdir_y(16, dir);
                    var fx = scrFX(s16_FxWarp, 1/3, xTest - lengthdir_x(16, dir), yTest - lengthdir_y(16, dir));
                    
                    if (die == 1)
                    {
                        fx.sprite_index = sFX_ExplosionSmall;
                        fx.image_speed = 0.5;
                        fx.x += 8;
                        fx.y += 8;
                    }
                    
                    if (!inLobby)
                    {
                        if (global.g16_camera_mode == UnknownEnum.Value_1)
                        {
                            if (yTest < _yview || yTest > (_yview + 216))
                            {
                                die = 1;
                                break;
                            }
                        }
                        else if (global.g16_camera_mode == UnknownEnum.Value_2)
                        {
                            if (xTest < _xview || xTest > ((_xview + 384) - 8))
                            {
                                die = 1;
                                break;
                            }
                        }
                    }
                    
                    if (wsafe++ >= 100)
                    {
                        die = 1;
                        break;
                    }
                }
                
                diag = instance_place(xTest, yTest, oBlockDPar);
                
                if (!instance_exists(diag))
                {
                    x = xTest - lengthdir_x(16, dir);
                    y = yTest - lengthdir_y(16, dir);
                    dir = scrWrap(dir + 180, 360);
                }
                else
                {
                    x = xTest;
                    y = yTest;
                    scrFX(s16_FxWarp, 1/3, xTest, yTest);
                    
                    if (instance_place(x, y, oBlockD1))
                        dir = 135;
                    else if (instance_place(x, y, oBlockD2))
                        dir = 45;
                    else if (instance_place(x, y, oBlockD3))
                        dir = 315;
                    else
                        dir = 225;
                }
            }
        }
        
        onNewTile = true;
        dirPrev = dir;
        scr16_TankUpdate();
        warpBuffer = false;
        warpTime = 10;
        goDir = 0;
    }
}

if (moveStep == 1)
{
    x += xStep;
    y += yStep;
    var pblock = instance_place(x, y + 16, o16_PushBlock);
    
    if (instance_exists(pblock))
    {
        if (pblock.state == 1)
        {
            x -= xStep;
            y -= yStep;
            xStep = 0;
            yStep = 0;
        }
    }
    
    scr16_TankUpdate();
    
    if (moveStep != 0)
        moveStep = 2;
}

if (moveStep == 2)
{
    if (tStep < mSpeed)
    {
        tStep++;
    }
    else
    {
        tStep = 0;
        x += xStep;
        y += yStep;
        xStep = 0;
        yStep = 0;
        onNewTile = true;
        scr16_TankUpdate();
        dirPrev = dir;
        
        if (moveStep != 0)
            moveStep = 3;
    }
}

if (moveStep == 3)
{
    if (tStep < mSpeed)
    {
        tStep++;
    }
    else
    {
        tStep = 0;
        moveStep = 0;
    }
}

if (moveStep == 0)
{
    if ((dir % 90) == 0)
    {
        if (instance_place(x + lengthdir_x(1, dir - 180), y + lengthdir_y(1, dir - 180), o16_bElectric))
            scr16_pDamage();
    }
}

if (airspin == -1)
{
    if (!place_meeting(x + lengthdir_x(1, dir + 180), y + lengthdir_y(1, dir + 180), oBlockPar))
    {
        airspin = 40;
        active = false;
        warpBuffer = false;
        scrInputClear();
    }
}
else
{
    airspin--;
    
    if ((airspin % 4) == 0)
    {
        dir = scrWrap(dir + 90, 360);
        scr16_TankUpdate();
    }
    
    if (airspin <= 0)
        die = 1;
}

if (place_meeting(x, y, o16_Mplat) || place_meeting(x, y, o16_SwitchDoor) || place_meeting(x, y, o16_AppearBlockSolid) || place_meeting(x, y, o16_PushBlock) || place_meeting(x, y, o16_Dropceil))
    die = 1;

if (onNewTile)
{
    onNewTile = false;
    var _xBeneath = x + lengthdir_x(16, dir + 180);
    var _yBeneath = y + lengthdir_y(16, dir + 180);
    
    if (inLobby)
    {
        var _capsulePad = instance_place(x, y + 1, o16_CapsulePad);
        
        if (instance_exists(_capsulePad))
        {
            with (_capsulePad)
            {
                if (state != STATE_IDLE)
                    continue;
                
                var timerMin = floor(global.g16_lvTime[dest] / 60 / 60);
                timerMin = string_format(timerMin, 2, 0);
                timerMin = string_replace_all(timerMin, " ", "0");
                var timerSec = floor(global.g16_lvTime[dest] / 60) % 60;
                timerSec = string_format(timerSec, 2, 0);
                timerSec = string_replace_all(timerSec, " ", "0");
                
                with (o16_Mas)
                {
                    scrSfx(soundCapsuleHeader, 50);
                    strTime = scrStringVal("best_time", timerMin, timerSec);
                    strDestination = scrString("destination") + ": " + lvName[_capsulePad.dest];
                    sectorClearStatus = _capsulePad.clearStatus;
                    displaySectorInfo = true;
                }
            }
        }
        else
        {
            with (o16_Mas)
                displaySectorInfo = false;
        }
    }
    
    if ((dir % 90) == 0)
    {
        var _coffeePad = instance_place(_xBeneath, _yBeneath, o16_CoffeePad);
        
        with (_coffeePad)
        {
            if (state != 0)
                continue;
            
            var _xSpawn = 0;
            var _ySpawn = 0;
            
            with (o16_Mas)
            {
                scrSfx(soundCoffeeReveal, 70);
                _xSpawn = xCoffeeSpawn[global.g16_lvCurr];
                _ySpawn = yCoffeeSpawn[global.g16_lvCurr];
            }
            
            if (global.g16_lvClear[global.g16_lvCurr] != UnknownEnum.Value_2)
                instance_create(_xSpawn, _ySpawn, o16_Coffee);
            else
                image_index = 2;
            
            visible = true;
            state = 1;
        }
    }
}

var coffee = instance_place(x, y, o16_Coffee);

if (instance_exists(coffee))
{
    with (o16_Mas)
        scrSfx(soundCoffeeCollect, 80);
    
    coffeeCollect = true;
    var fx = instance_create(coffee.x, coffee.y, o16_FxExplosion);
    fx.visible = false;
    
    with (coffee)
        instance_destroy();
}

if (die == 1)
    scr16_pDamage();

var checkpoint = instance_place(x, y + 16, o16_Checkpoint);

if (instance_exists(checkpoint))
{
    if (x == checkpoint.x && dir == 90)
    {
        checkpoint.tGhost = 90;
        
        if (!checkpoint.active)
        {
            if (!firstFrame)
            {
                with (o16_Mas)
                    scrSfx(soundCheckpoint, 70);
            }
            
            global.g16_xCP = checkpoint.x;
            global.g16_yCP = checkpoint.y;
            
            with (o16_Checkpoint)
            {
                active = false;
                t = 0;
                image_index = 1;
            }
            
            with (checkpoint)
                active = true;
        }
    }
}

var pitstop = instance_place(x, y + 16, o16_Pitstop);

if (instance_exists(pitstop))
{
    if (x == pitstop.x && pitstop.active && dir == 90)
    {
        with (o16_Mas)
            scrSfx(soundTankSwap, 60);
        
        global.g16_tankCurr = pitstop.num;
        
        if (instance_exists(tank))
            tank.mySprite = global.g16_tankCurr;
        
        with (o16_Pitstop)
            init = false;
        
        scrSaveGame(0);
    }
}

var camChange = instance_place(x, y, o16_CamChange);

if (instance_exists(camChange))
{
    var _hardTrans = false;
    
    with (o16_Mas)
    {
        if (camChange.xCamMin != -1)
            xCamMin = camChange.xCamMin;
        
        if (camChange.xCamMax != -1)
            xCamMax = camChange.xCamMax;
        
        if (camChange.yCamMin != -1)
            yCamMin = camChange.yCamMin;
        
        if (camChange.yCamMax != -1)
            yCamMax = camChange.yCamMax;
        
        if (camChange.camMode != -1)
            global.g16_camera_mode = camChange.camMode;
        
        if (camChange.hardTrans && (xCamMin != xv || yCamMin != yv))
        {
            _hardTrans = true;
            lobbyTrans = true;
        }
    }
    
    if (_hardTrans)
    {
        active = false;
        
        with (o16_TankShot)
            instance_destroy();
        
        with (o16_TankShotWarp)
            instance_destroy();
        
        with (oFxDummy)
            instance_destroy();
        
        with (o16_CapsulePad)
            visible = false;
        
        with (o16_AppearBlock)
            visible = false;
        
        with (o16_Npc)
            visible = false;
        
        scrInputClear();
    }
    
    with (camChange)
    {
        nudge = true;
        x -= 100000;
    }
}

firstFrame = false;

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
