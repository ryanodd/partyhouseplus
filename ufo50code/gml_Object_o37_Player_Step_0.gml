if (!verify(o37_Game))
{
    speed = 0;
    exit;
}

if (!verify(oGame))
{
    speed = 0;
    exit;
}

if (o37_Game.shakeCount > 0)
{
    speed = 0;
    exit;
}

if (!visible)
{
    if (state == 103)
    {
        xVel = 0;
        yVel = 0;
        
        if (!oGame.fadeOut && oGame.sprite_index == sFadeBlack)
        {
            with (o37_Game)
                state = 1000;
            
            state = 104;
        }
    }
    
    speed = 0;
    exit;
}
else if (sprite_index == s37_PlayerDis)
{
    y -= 0.4;
    speed = 0;
    exit;
}

if (verify(oTextBox))
{
    speed = 0;
    exit;
}

if (o37_Game.state == 1)
{
    speed = 0;
    exit;
}
else if (o37_Game.state == 2)
{
    speed = 0;
    exit;
}

if (state == 200)
{
    y -= 4;
    
    if (y < (camera_get_view_y(view_get_camera(0)) - 16))
    {
        i = teleporterNum + 1;
        
        if (i > 3)
            i = 0;
        
        while (true)
        {
            if (o37_Game.teleporter[i] == 1)
                break;
            
            i += 1;
            
            if (i > 3)
                i = 0;
        }
        
        if (i == 0)
        {
            x = 1392;
            y = 1168;
            
            with (o37_Game)
            {
                currArea = 5;
                areaX = 1152;
                areaY = 656;
                areaWidth = screenWidth;
                areaHeight = screenHeight * 3;
            }
        }
        else if (i == 1)
        {
            x = 2544;
            y = 1408;
            
            with (o37_Game)
            {
                currArea = 6;
                areaX = 1536;
                areaY = 864;
                areaWidth = screenWidth * 3;
                areaHeight = screenHeight * 3;
            }
        }
        else if (i == 2)
        {
            x = 4096;
            y = 1152;
            
            with (o37_Game)
            {
                currArea = 17;
                areaX = 3840;
                areaY = 656;
                areaWidth = screenWidth;
                areaHeight = 1072;
            }
        }
        else if (i == 3)
        {
            x = 2592;
            y = 112;
            
            with (o37_Game)
            {
                currArea = 12;
                areaX = 1536;
                areaY = 0;
                areaWidth = screenWidth * 3;
                areaHeight = screenHeight * 2;
            }
        }
        
        with (o37_Teleporter)
        {
            if (active)
                paused = true;
        }
        
        with (o37__EnemyShot)
            instance_destroy();
        
        with (o37_eSnakeSlime)
            instance_destroy();
        
        with (o37___MoonDrop)
            instance_destroy();
        
        state = 201;
        oGame.fadeOut = true;
    }
    
    speed = 0;
    exit;
}
else if (state == 201)
{
    if (!oGame.fadeOut)
    {
        state = 0;
        alarm[10] = -1;
        
        with (o37_Game)
        {
            state = 0;
            scrDeactivateOutsideArea(areaX, areaY, areaWidth, areaHeight);
            instance_activate_object(o37__DunEnter);
            instance_activate_object(o37__Water);
            
            with (o37_Teleporter)
            {
                if (active)
                    paused = true;
            }
        }
    }
}

if (invincibility > 0)
    invincibility -= 1;

if (blink > 0)
    blink -= 1;

if (stagger > 0)
{
    stagger -= 1;
    
    if (stagger == 0)
        speed = 0;
}
else
{
    speed = 0;
}

if (state == 100)
{
    xVel = 0;
    yVel = 0;
    
    if (!oGame.fadeOut && oGame.sprite_index == sFadeBlack)
    {
        with (o37_Game)
        {
            drops += tDrops;
            ingots += tIngots;
            science += tScience;
            silk += tSilk;
            tokens += tTokens;
            meat += tMeat;
            
            if (tGear > 0)
                gear = tGear;
            
            if (tShipPart1 > 0)
                shipPart1 = tShipPart1;
            
            if (tShipPart2 > 0)
                shipPart2 = tShipPart2;
            
            if (tShipPart3 > 0)
                shipPart3 = tShipPart3;
            
            if (tGold > 0)
                gold = tGold;
            
            if (tGun > 0)
                gun = tGun;
            
            tDrops = 0;
            tIngots = 0;
            tScience = 0;
            tSilk = 0;
            tTokens = 0;
            tMeat = 0;
            tGold = 0;
            tGun = 0;
            meatTime = 0;
            reset = true;
            currArea = 0;
            areaX = 0;
            areaY = 0;
            areaWidth = 768;
            areaHeight = 648;
            returnHome = true;
            textFirst = false;
            scr37_GetElapsedTime();
        }
        
        scrSaveGame(0);
        room_goto(rm37_Incremental);
    }
    
    exit;
}
else if (state == 101)
{
    xVel = 0;
    yVel = 0;
    
    if (!oGame.fadeOut && (oGame.sprite_index == sFadeBlack || oGame.fadeIn))
    {
        with (o37_Game)
        {
            with (o37_eTwister)
                instance_destroy();
            
            alarm[0] = -1;
            prevArea = currArea;
        }
        
        scr37_ProtectPlayer();
        
        switch (o37_Game.currArea)
        {
            case 2:
                n = 0;
                break;
            
            case 6:
                n = 1;
                break;
            
            case 7:
                n = 2;
                break;
            
            case 9:
                n = 3;
                break;
            
            case 10:
                n = 4;
                break;
            
            case 11:
                n = 5;
                break;
            
            case 12:
                n = 6;
                break;
            
            default:
                n = 0;
                break;
        }
        
        switch (o37_Game.dunLoc[n])
        {
            case 0:
                with (o37_Game)
                {
                    currArea = -1;
                    areaX = 768;
                    areaY = 3280;
                    areaWidth = 384;
                    areaHeight = 216;
                }
                
                x = 960;
                y = 3456;
                break;
            
            case 1:
                with (o37_Game)
                {
                    currArea = -1;
                    areaX = 1920;
                    areaY = 3280;
                    areaWidth = 384;
                    areaHeight = 216;
                }
                
                x = 2112;
                y = 3456;
                break;
            
            case 2:
                with (o37_Game)
                {
                    currArea = -1;
                    areaX = 3840;
                    areaY = 3280;
                    areaWidth = 384;
                    areaHeight = 216;
                }
                
                x = 4032;
                y = 3456;
                break;
            
            case 3:
                with (o37_Game)
                {
                    currArea = -1;
                    areaX = 2304;
                    areaY = 3280;
                    areaWidth = 384;
                    areaHeight = 216;
                }
                
                x = 2496;
                y = 3456;
                break;
            
            case 4:
                with (o37_Game)
                {
                    currArea = -1;
                    areaX = 2688;
                    areaY = 3280;
                    areaWidth = 384;
                    areaHeight = 216;
                }
                
                x = 2880;
                y = 3456;
                break;
            
            case 5:
                with (o37_Game)
                {
                    currArea = -1;
                    areaX = 3072;
                    areaY = 3280;
                    areaWidth = 384;
                    areaHeight = 216;
                }
                
                x = 3264;
                y = 3456;
                break;
            
            case 6:
                with (o37_Game)
                {
                    currArea = -1;
                    areaX = 3456;
                    areaY = 3280;
                    areaWidth = 384;
                    areaHeight = 216;
                }
                
                x = 3648;
                y = 3456;
                break;
        }
        
        state = 0;
    }
    
    exit;
}
else if (state == 102)
{
    xVel = 0;
    yVel = 0;
    
    if (!oGame.fadeOut && oGame.sprite_index == sFadeBlack)
    {
        if (o37_Game.prevArea == 2)
        {
            with (o37_Game)
            {
                currArea = prevArea;
                areaX = 0;
                areaY = 1296;
                areaWidth = screenWidth * 2;
                areaHeight = screenHeight * 4;
            }
            
            x = 128;
            y = 1360;
        }
        else if (o37_Game.prevArea == 6)
        {
            with (o37_Game)
            {
                currArea = prevArea;
                areaX = 1536;
                areaY = 864;
                areaWidth = screenWidth * 3;
                areaHeight = screenHeight * 3;
            }
            
            x = 1712;
            y = 960;
        }
        else if (o37_Game.prevArea == 7)
        {
            with (o37_Game)
            {
                currArea = prevArea;
                areaX = 2688;
                areaY = 1504;
                areaWidth = screenWidth * 2;
                areaHeight = screenHeight * 3;
            }
            
            x = 2880;
            y = 1824;
        }
        else if (o37_Game.prevArea == 9)
        {
            with (o37_Game)
            {
                currArea = prevArea;
                areaX = 3456;
                areaY = 1728;
                areaWidth = screenWidth * 2;
                areaHeight = screenHeight * 2;
            }
            
            x = 3856;
            y = 1824;
        }
        else if (o37_Game.prevArea == 10)
        {
            with (o37_Game)
            {
                currArea = prevArea;
                areaX = 2688;
                areaY = 864;
                areaWidth = screenWidth * 3;
                areaHeight = screenHeight * 3;
            }
            
            x = 3696;
            y = 928;
        }
        else if (o37_Game.prevArea == 11)
        {
            with (o37_Game)
            {
                alarm[0] = 1;
                currArea = prevArea;
                areaX = 0;
                areaY = 0;
                areaWidth = screenWidth * 4;
                areaHeight = screenHeight * 3;
            }
            
            x = 160;
            y = 96;
        }
        else if (o37_Game.prevArea == 12)
        {
            with (o37_Game)
            {
                alarm[0] = 1;
                currArea = prevArea;
                areaX = 1536;
                areaY = 0;
                areaWidth = screenWidth * 3;
                areaHeight = screenHeight * 2;
            }
            
            x = 2480;
            y = 96;
        }
        
        sprite_index = s37_PlayerD;
        state = 0;
        
        with (o37_Game)
        {
            scrDeactivateOutsideArea(areaX, areaY, areaWidth, areaHeight);
            instance_activate_object(o37__DunEnter);
            instance_activate_object(o37_Teleporter);
            instance_activate_object(o37__Water);
        }
        
        scr37_ProtectPlayer();
    }
    
    exit;
}
else if (state == 900)
{
    with (o37_Game)
    {
        secsPerMeat = 120 + (prest3 * 20);
        meatCount = meat;
        secsCount = 0;
        totalSecsCount = 0;
        numMeatsCounted = 0;
        meatCountSpeed = 5;
    }
    
    if (scrTransitionDone())
    {
        state++;
        miscCount = 0;
    }
}
else if (state == 901)
{
    if (miscCount++ >= 64)
    {
        state++;
        miscCount = 0;
        
        with (o37_Game)
        {
            scrSfx(soundMeatConvert, 100);
            meatCount--;
        }
    }
}
else if (state == 902)
{
    with (o37_Game)
    {
        secsCount = min(secsPerMeat, secsCount + meatCountSpeed);
        
        if (secsCount == secsPerMeat)
        {
            totalSecsCount += secsCount;
            secsCount = 0;
            
            if (meatCount == 0)
            {
                other.state++;
                meatTime = (totalSecsCount + 1) * 60;
                meatTimeDisp = meatTime;
                meat = 0;
            }
            else
            {
                meatCount--;
                numMeatsCounted++;
                
                if (numMeatsCounted >= 5)
                    meatCountSpeed += 2;
                
                scrSfx(soundMeatConvert, 101);
            }
        }
    }
}
else if (state == 903)
{
    if (miscCount++ >= 64)
    {
        state++;
        miscCount = 0;
    }
}
else if (state == 904)
{
    with (o37_Game)
    {
        muteBGM();
        stateBGM = 0;
        tBGM = 0;
        fadeOut = true;
        scrSfx(soundTransition, 85);
        returnDead = false;
        currArea = 0;
        areaX = 1536;
        areaY = 1504;
        areaWidth = screenWidth * 3;
        areaHeight = screenHeight * 3;
        tTokens = tokens;
        tokens = 0;
    }
    
    if (!global.attractMode)
    {
        global.timeStampIncremental = scrCurrentTime();
        global.timeSumIncremental = 0;
    }
    
    room_goto(rm37_Incremental2);
}

if (state >= 900)
    exit;

if (verify(o37_Game))
{
    if (o37_Game.state == 2)
        exit;
}

scrGetInput(0);

if (!verify(o37_Game))
    exit;

if (hp < 1)
{
    xVel = 0;
    yVel = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (moveCount > -16)
    {
        sprite_index = s37_PlayerDead;
        faceLeft = false;
        alarm[10] = -1;
        moveCount -= 1;
        
        if (moveCount == -16)
        {
            scrBGM(bgm37_dead);
            instance_create(x, y, o37_PlayerDead);
            
            for (j = 0; j < 7; j++)
            {
                for (i = 0; i < 12; i++)
                    instance_create(camera_get_view_x(view_get_camera(0)) + (i * 32), camera_get_view_y(view_get_camera(0)) + (j * 32), o37_bgBlack);
            }
        }
    }
    else if (o37_PlayerDead.y < (camera_get_view_y(view_get_camera(0)) + 160))
    {
        if (global.attractMode)
        {
            scrExitToTitleScreen();
            exit;
        }
        
        y += 1;
        o37_PlayerDead.y += 1;
    }
    else if (!instance_exists(o37_SlardGameOver))
    {
        instance_create(x, y - 32, o37_SlardGameOver);
        scrDrawTextBoxSplit(scrString("pushed_too_hard_again"));
    }
    else if (!instance_exists(oTextBox) && room == rm37_Incremental2)
    {
        muteBGM();
        
        if (verify(o37_Game))
        {
            o37_Game.stateBGM = 0;
            o37_Game.tBGM = 0;
        }
        
        with (o37_PlayerDead)
            instance_destroy();
        
        with (o37_SlardGameOver)
            instance_destroy();
        
        with (o37_Game)
        {
            returnDead = true;
            tDrops = 0;
            tIngots = 0;
            tScience = 0;
            tSilk = 0;
            tTokens = 0;
            tMeat = 0;
            tGear = 0;
            tShipPart1 = 0;
            tShipPart2 = 0;
            tShipPart3 = 0;
            tGold = 0;
            tGun = 0;
        }
        
        if (!oGame.fadeOut && state != 100)
        {
            oGame.fadeOut = true;
            state = 100;
        }
    }
    
    exit;
}

if (stunCount > 0)
{
    speed = 0;
    stunCount -= 1;
    
    if (stunCount == 0)
    {
        if (sprite_index == s37_pAttackU)
            sprite_index = s37_PlayerU;
        else if (sprite_index == s37_pAttackD)
            sprite_index = s37_PlayerD;
        else if (sprite_index == s37_pAttackR)
            sprite_index = s37_PlayerR;
    }
    else
    {
        exit;
    }
}

xVel = 0;
yVel = 0;

if (skipFrame)
{
    skipFrame = false;
    exit;
}

accelerate = false;

if (stagger > 0 && speed > 0)
{
    holdLeft = false;
    holdRight = false;
    holdUp = false;
    holdDown = false;
}

if (oGame.sprite_index == sFadeBlack || oGame.sprite_index == sFadeOutDiamond || oGame.sprite_index == sFadeInDiamond)
{
    holdLeft = false;
    holdRight = false;
    holdUp = false;
    holdDown = false;
}

if (holdUp && holdRight)
{
    faceLeft = false;
    direction = 45;
    
    if (sprite_index == s37_PlayerD)
        sprite_index = s37_PlayerR;
}
else if (holdUp && holdLeft)
{
    faceLeft = true;
    direction = 135;
    
    if (sprite_index == s37_PlayerD)
        sprite_index = s37_PlayerR;
}
else if (holdDown && holdLeft)
{
    faceLeft = true;
    direction = 225;
    
    if (sprite_index == s37_PlayerU)
        sprite_index = s37_PlayerR;
}
else if (holdDown && holdRight)
{
    faceLeft = false;
    direction = 315;
    
    if (sprite_index == s37_PlayerU)
        sprite_index = s37_PlayerR;
}
else if (holdUp)
{
    faceLeft = false;
    direction = 90;
    sprite_index = s37_PlayerU;
}
else if (holdLeft)
{
    faceLeft = true;
    direction = 180;
    sprite_index = s37_PlayerR;
}
else if (holdDown)
{
    faceLeft = false;
    direction = 270;
    sprite_index = s37_PlayerD;
}
else if (holdRight)
{
    faceLeft = false;
    direction = 0;
    sprite_index = s37_PlayerR;
}

if (sprite_index == s37_PlayerU || sprite_index == s37_PlayerD)
    faceLeft = false;

if (holdUp)
{
    currSpeed = approach(currSpeed, walkSpeed, acc);
    yVel -= currSpeed;
    accelerate = true;
}
else if (holdDown)
{
    currSpeed = approach(currSpeed, walkSpeed, acc);
    yVel += currSpeed;
    accelerate = true;
}

if (holdLeft)
{
    currSpeed = approach(currSpeed, walkSpeed, acc);
    xVel -= currSpeed;
    accelerate = true;
}
else if (holdRight)
{
    currSpeed = approach(currSpeed, walkSpeed, acc);
    xVel += currSpeed;
    accelerate = true;
}

if (!accelerate)
    currSpeed = 0;

if ((sqr(xVel) + sqr(yVel)) > sqr(currSpeed))
{
    xVel *= sqrt(0.5);
    yVel *= sqrt(0.5);
}

event_user(1);
var tx = xVel;
var ty = yVel;
var smoothThresh = 12;

if (xVel != 0)
{
    obj = instance_place(x + xVel, y, obj_floor);
    
    if (!instance_exists(obj))
        obj = instance_place(x + xVel, y, o37__Water);
    
    if (instance_exists(obj))
    {
        if (xVel > 0)
        {
            if (!place_meeting(x + 1, y, obj_floor) && !place_meeting(x + 1, y, o37__Water))
                x += 1;
        }
        else if (xVel < 0)
        {
            if (!place_meeting(x - 1, y, obj_floor) && !place_meeting(x - 1, y, o37__Water))
                x -= 1;
        }
        
        xVel = 0;
        
        if (yVel == 0)
        {
            if (!place_meeting(x + tx, y - (smoothThresh / 2), obj_floor) && !place_meeting(x + tx, y - (smoothThresh / 2), o37__Water))
                yVel = -1;
            else if (!place_meeting(x + tx, y - smoothThresh, obj_floor) && !place_meeting(x + tx, y - smoothThresh, o37__Water))
                yVel = -1;
            else if (!place_meeting(x + tx, y + (smoothThresh / 2), obj_floor) && !place_meeting(x + tx, y + (smoothThresh / 2), o37__Water))
                yVel = 1;
            else if (!place_meeting(x + tx, y + smoothThresh, obj_floor) && !place_meeting(x + tx, y + smoothThresh, o37__Water))
                yVel = 1;
        }
    }
}

if (yVel != 0)
{
    obj = instance_place(x, y + yVel, obj_floor);
    
    if (!instance_exists(obj))
        obj = instance_place(x, y + yVel, o37__Water);
    
    if (instance_exists(obj))
    {
        if (yVel > 0)
        {
            if (!place_meeting(x, y + 1, obj_floor) && !place_meeting(x, y + 1, o37__Water))
                y += 1;
        }
        else if (!place_meeting(x, y - 1, obj_floor) && !place_meeting(x, y - 1, o37__Water))
        {
            y -= 1;
        }
        
        yVel = 0;
        
        if (xVel == 0)
        {
            if (!place_meeting(x - (smoothThresh / 2), y + ty, obj_floor) && !place_meeting(x - (smoothThresh / 2), y + ty, o37__Water))
                xVel = -1;
            else if (!place_meeting(x - smoothThresh, y + ty, obj_floor) && !place_meeting(x - smoothThresh, y + ty, o37__Water))
                xVel = -1;
            else if (!place_meeting(x + (smoothThresh / 2), y + ty, obj_floor) && !place_meeting(x + (smoothThresh / 2), y + ty, o37__Water))
                xVel = 1;
            else if (!place_meeting(x + smoothThresh, y + ty, obj_floor) && !place_meeting(x + smoothThresh, y + ty, o37__Water))
                xVel = 1;
        }
    }
}

if (place_meeting(x + xVel, y + yVel, o37__SlopeL))
{
    if (holdLeft && holdDown)
    {
        xVel = 0;
        yVel = 0;
    }
    else if (xVel < 0 && yVel == 0)
    {
        xVel *= sqrt(0.5);
        yVel = xVel;
    }
    else if (yVel > 0 && xVel == 0)
    {
        yVel *= sqrt(0.5);
        xVel = yVel;
    }
}

if (place_meeting(x + xVel, y + yVel, o37__SlopeR))
{
    if (holdRight && holdDown)
    {
        xVel = 0;
        yVel = 0;
    }
    else if (xVel > 0 && yVel == 0)
    {
        xVel *= sqrt(0.5);
        yVel = -xVel;
    }
    else if (yVel > 0 && xVel == 0)
    {
        yVel *= sqrt(0.5);
        xVel = -yVel;
    }
}

if (place_meeting(x + xVel, y + yVel, o37__SlopeLD))
{
    if (holdLeft && holdUp)
    {
        xVel = 0;
        yVel = 0;
    }
    else if (xVel < 0 && yVel == 0)
    {
        xVel *= sqrt(0.5);
        yVel = -xVel;
    }
    else if (yVel < 0 && xVel == 0)
    {
        yVel *= sqrt(0.5);
        xVel = -yVel;
    }
}

if (place_meeting(x + xVel, y + yVel, o37__SlopeRD))
{
    if (holdRight && holdUp)
    {
        xVel = 0;
        yVel = 0;
    }
    else if (xVel > 0 && yVel == 0)
    {
        xVel *= sqrt(0.5);
        yVel = xVel;
    }
    else if (yVel < 0 && xVel == 0)
    {
        yVel *= sqrt(0.5);
        xVel = yVel;
    }
}

if (instance_place(x + hspeed, y, obj_floor) || instance_place(x + hspeed, y, o37__Water))
    speed = 0;

if (instance_place(x, y + vspeed, obj_floor) || instance_place(x, y + vspeed, o37__Water))
    speed = 0;

if (instance_place(x + hspeed, y + vspeed, o37__DoorBlock))
    speed = 0;

var web = instance_place(x, y, o37_eWeb);

if (instance_exists(web))
{
    xVel = 0;
    yVel = 0;
    
    with (web)
        depth = 0;
}

hsf += xVel;
vsf += yVel;
var h = hsf & -1;
var v = vsf & -1;
x += h;
y += v;
hsf -= h;
vsf -= v;

if (room == rm37_Incremental)
{
    if (y < 0)
    {
        scrTransition(3, 24, 0, -200, false);
        
        with (o37_Game)
            scrSfx(soundTransition, 85);
        
        state = 900;
    }
}
else if (o37_Game.currArea == -1)
{
    if (x <= o37_Game.areaX)
    {
        with (o37_Game)
            scr37_SetUpAreaTransition(180, -1);
        
        exit;
    }
    else if (x >= (o37_Game.areaX + o37_Game.areaWidth))
    {
        with (o37_Game)
            scr37_SetUpAreaTransition(0, -1);
        
        exit;
    }
    else if (y <= o37_Game.areaY)
    {
        with (o37_Game)
            scr37_SetUpAreaTransition(90, -1);
        
        exit;
    }
    else if (y >= (o37_Game.areaY + o37_Game.areaHeight))
    {
        if (y > 3472)
        {
            if (!oGame.fadeOut && state != 102)
            {
                muteBGM();
                
                if (verify(o37_Game))
                {
                    o37_Game.stateBGM = 0;
                    o37_Game.tBGM = 0;
                    scrSfx(o37_Game.soundTransition, 85);
                }
                
                oGame.fadeOut = true;
                state = 102;
            }
        }
        else
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(270, -1);
        }
        
        exit;
    }
}
else if (room == rm37_Incremental2)
{
    if (o37_Game.currArea == 0)
    {
        if (x <= o37_Game.areaX)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(180, 1);
            
            exit;
        }
        else if (x >= (o37_Game.areaX + o37_Game.areaWidth))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(0, 7);
            
            exit;
        }
        else if (y <= o37_Game.areaY)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(90, 6);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 1)
    {
        if (x <= o37_Game.areaX)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(180, 2);
            
            exit;
        }
        else if (x >= (o37_Game.areaX + o37_Game.areaWidth))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(0, 0);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 2)
    {
        if (x >= (o37_Game.areaX + o37_Game.areaWidth))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(0, 1);
            
            exit;
        }
        else if (y <= o37_Game.areaY)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(90, 4);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 4)
    {
        if (x >= (o37_Game.areaX + o37_Game.areaWidth))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(0, 5);
            
            exit;
        }
        else if (y >= (o37_Game.areaY + o37_Game.areaHeight))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(270, 2);
            
            exit;
        }
        else if (y <= o37_Game.areaY)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(90, 11);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 5)
    {
        if (x <= o37_Game.areaX)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(180, 4);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 6)
    {
        if (x >= (o37_Game.areaX + o37_Game.areaWidth))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(0, 10);
            
            exit;
        }
        else if (y <= o37_Game.areaY)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(90, 13);
            
            exit;
        }
        else if (y >= (o37_Game.areaY + o37_Game.areaHeight))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(270, 0);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 7)
    {
        if (x <= o37_Game.areaX)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(180, 0);
            
            exit;
        }
        else if (x >= (o37_Game.areaX + o37_Game.areaWidth))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(0, 8);
            
            exit;
        }
        else if (y <= o37_Game.areaY)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(90, 10);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 8)
    {
        if (x <= o37_Game.areaX)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(180, 7);
            
            exit;
        }
        else if (y >= (o37_Game.areaY + o37_Game.areaHeight))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(270, 9);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 9)
    {
        if (y <= o37_Game.areaY)
        {
            if (x < 3840)
            {
                with (o37_Game)
                    scr37_SetUpAreaTransition(90, 8);
            }
            else
            {
                with (o37_Game)
                    scr37_SetUpAreaTransition(90, 17);
            }
            
            exit;
        }
    }
    else if (o37_Game.currArea == 10)
    {
        if (x <= o37_Game.areaX)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(180, 6);
            
            exit;
        }
        else if (x >= (o37_Game.areaX + o37_Game.areaWidth))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(0, 17);
            
            exit;
        }
        else if (y <= o37_Game.areaY)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(90, 15);
            
            exit;
        }
        else if (y >= (o37_Game.areaY + o37_Game.areaHeight))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(270, 7);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 11)
    {
        if (x >= (o37_Game.areaX + o37_Game.areaWidth))
        {
            if (y < 432)
            {
                with (o37_Game)
                    scr37_SetUpAreaTransition(0, 12);
            }
            else
            {
                with (o37_Game)
                    scr37_SetUpAreaTransition(0, 13);
            }
            
            exit;
        }
        else if (y >= (o37_Game.areaY + o37_Game.areaHeight))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(270, 4);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 12)
    {
        if (x <= o37_Game.areaX)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(180, 11);
            
            exit;
        }
        else if (y >= (o37_Game.areaY + o37_Game.areaHeight))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(270, 13);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 13)
    {
        if (x >= (o37_Game.areaX + o37_Game.areaWidth))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(0, 15);
            
            exit;
        }
        else if (x <= o37_Game.areaX)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(180, 11);
            
            exit;
        }
        else if (y <= o37_Game.areaY)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(90, 12);
            
            exit;
        }
        else if (y >= (o37_Game.areaY + o37_Game.areaHeight))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(270, 6);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 14)
    {
        if (y >= (o37_Game.areaY + o37_Game.areaHeight))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(270, 15);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 15)
    {
        if (x <= o37_Game.areaX)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(180, 13);
            
            exit;
        }
        else if (x >= (o37_Game.areaX + o37_Game.areaWidth))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(0, 16);
            
            exit;
        }
        else if (y <= o37_Game.areaY)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(90, 14);
            
            exit;
        }
        else if (y >= (o37_Game.areaY + o37_Game.areaHeight))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(270, 10);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 16)
    {
        if (x <= o37_Game.areaX)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(180, 15);
            
            exit;
        }
        else if (y >= (o37_Game.areaY + o37_Game.areaHeight))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(270, 17);
            
            exit;
        }
    }
    else if (o37_Game.currArea == 17)
    {
        if (x <= o37_Game.areaX)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(180, 10);
            
            exit;
        }
        else if (y <= o37_Game.areaY)
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(90, 16);
            
            exit;
        }
        else if (y >= (o37_Game.areaY + o37_Game.areaHeight))
        {
            with (o37_Game)
                scr37_SetUpAreaTransition(270, 9);
            
            exit;
        }
    }
    
    if (y > 2160)
    {
        if (!oGame.fadeOut && state != 100)
        {
            muteBGM();
            
            if (verify(o37_Game))
            {
                o37_Game.stateBGM = 0;
                o37_Game.tBGM = 0;
                scrSfx(o37_Game.soundTransition, 85);
            }
            
            oGame.fadeOut = true;
            state = 100;
        }
    }
}

if (fire1pressed)
{
    if (!instance_exists(o37_YoYo))
    {
        if (verify(o37_Game))
            scrSfx(o37_Game.soundYoyo, 20);
        
        if (sprite_index == s37_PlayerU)
        {
            sprite_index = s37_pAttackU;
            var ob = instance_create(x, y - 11 - 8 - 16, o37_YoYo);
            ob.direction = 90;
            ob.depth = depth + 2;
            ob.xHit = x;
            ob.yHit = y - 28 - 8;
            
            if (o37_Game.shopBought[4] == 1)
            {
                ob.sprite_index = s37_YoYo3D;
                ob.damage = 3;
            }
            else if (o37_Game.shopBought[0] == 1)
            {
                ob.sprite_index = s37_YoYo2D;
                ob.damage = 2;
            }
            else
            {
                ob.sprite_index = s37_YoYoD;
            }
        }
        else if (sprite_index == s37_PlayerD)
        {
            sprite_index = s37_pAttackD;
            var ob = instance_create(x, y + 15 + 8, o37_YoYo);
            ob.direction = 180;
            ob.depth = depth - 2;
            ob.xHit = x;
            ob.yHit = (y + 32) - 8;
            
            if (o37_Game.shopBought[4] == 1)
            {
                ob.sprite_index = s37_YoYo3D;
                ob.damage = 3;
            }
            else if (o37_Game.shopBought[0] == 1)
            {
                ob.sprite_index = s37_YoYo2D;
                ob.damage = 2;
            }
            else
            {
                ob.sprite_index = s37_YoYoD;
            }
        }
        else if (sprite_index == s37_PlayerR)
        {
            sprite_index = s37_pAttackR;
            
            if (faceLeft)
            {
                var ob = instance_create(x - 15 - 16, (y + 4) - 8, o37_YoYo);
                ob.direction = 180;
                ob.depth = depth;
                ob.xHit = x - 32;
                ob.yHit = (y + 4) - 8;
                
                if (o37_Game.shopBought[4] == 1)
                {
                    ob.sprite_index = s37_YoYo3R;
                    ob.damage = 3;
                }
                else if (o37_Game.shopBought[0] == 1)
                {
                    ob.sprite_index = s37_YoYo2R;
                    ob.damage = 2;
                }
                else
                {
                    ob.sprite_index = s37_YoYoR;
                }
            }
            else
            {
                var ob = instance_create(x + 15 + 16, (y + 4) - 8, o37_YoYo);
                ob.direction = 0;
                ob.depth = depth;
                ob.xHit = x + 32;
                ob.yHit = (y + 4) - 8;
                
                if (o37_Game.shopBought[4] == 1)
                {
                    ob.sprite_index = s37_YoYo3R;
                    ob.damage = 3;
                }
                else if (o37_Game.shopBought[0] == 1)
                {
                    ob.sprite_index = s37_YoYo2R;
                    ob.damage = 2;
                }
                else
                {
                    ob.sprite_index = s37_YoYoR;
                }
            }
        }
    }
    
    stunCount = 20;
}
else if (fire2pressed)
{
    if (canCheck)
    {
        checkObj = instance_place(x + (16 * dcos(direction)), y - 8 - (16 * dsin(direction)), o37__Thing);
        
        if (instance_exists(checkObj))
        {
            checkObj.activate = true;
            canCheck = false;
        }
    }
    
    if (room == rm37_Incremental && canCheck)
    {
        checkObj = instance_place(x + (16 * dcos(direction)), y - (16 * dsin(direction)), o37_Helper);
        
        if (instance_exists(checkObj))
        {
            checkObj.activate = true;
            canCheck = false;
        }
    }
    
    if (room == rm37_Incremental && canCheck)
    {
        checkObj = instance_place(x + (16 * dcos(direction)), y - (16 * dsin(direction)), o37_Tiramisu);
        
        if (instance_exists(checkObj))
        {
            checkObj.activate = true;
            canCheck = false;
        }
    }
    
    if (room == rm37_Incremental && canCheck)
    {
        checkObj = instance_place(x + (16 * dcos(direction)), y - (16 * dsin(direction)), o37_Unktomi);
        
        if (instance_exists(checkObj))
        {
            checkObj.activate = true;
            canCheck = false;
        }
    }
    
    if (canCheck)
    {
        checkObj = instance_place(x + (16 * dcos(direction)), y - (16 * dsin(direction)), o37_Plant);
        
        if (instance_exists(checkObj))
        {
            checkObj.activate = true;
            canCheck = false;
        }
    }
    
    if (room == rm37_Incremental2 && canCheck && (o37_Game.gun > 0 || o37_Game.tGun > 0))
    {
        canCheck = false;
        
        if (o37_Game.tDrops < 1)
        {
            with (o37_Game)
            {
                scrSfx(soundPilotShootNope, 20);
                noAmmoCount = 60;
            }
        }
        else if (!instance_exists(o37_YoYo))
        {
            with (o37_Game)
                scrSfx(soundPilotShoot, 20);
            
            if (sprite_index == s37_PlayerU)
            {
                sprite_index = s37_pAttackU;
                var ob = instance_create(x, y - 36, o37_PlayerHit);
                ob.alarm[0] = -1;
                ob.direction = 90;
                ob.speed = 3;
                ob.sprite_index = s37_pShot;
                ob.visible = true;
                ob = instance_create(x, y - 35, o37_YoYo);
                ob.sprite_index = s37_GunU;
                ob.direction = 90;
                ob.depth = depth + 1;
            }
            else if (sprite_index == s37_PlayerD)
            {
                sprite_index = s37_pAttackD;
                var ob = instance_create(x, y + 24, o37_PlayerHit);
                ob.alarm[0] = -1;
                ob.direction = 270;
                ob.speed = 3;
                ob.sprite_index = s37_pShot;
                ob.visible = true;
                ob = instance_create(x, y + 23, o37_YoYo);
                ob.sprite_index = s37_GunD;
                ob.direction = 180;
                ob.depth = depth - 1;
            }
            else if (sprite_index == s37_PlayerR)
            {
                sprite_index = s37_pAttackR;
                
                if (faceLeft)
                {
                    var ob = instance_create(x - 32, y - 4, o37_PlayerHit);
                    ob.alarm[0] = -1;
                    ob.direction = 180;
                    ob.speed = 3;
                    ob.sprite_index = s37_pShot;
                    ob.visible = true;
                    ob = instance_create(x - 15 - 16, y - 4, o37_YoYo);
                    ob.sprite_index = s37_GunR;
                    ob.direction = 180;
                    ob.depth = depth;
                }
                else
                {
                    var ob = instance_create(x + 32, y - 4, o37_PlayerHit);
                    ob.alarm[0] = -1;
                    ob.direction = 0;
                    ob.speed = 3;
                    ob.sprite_index = s37_pShot;
                    ob.visible = true;
                    ob = instance_create(x + 31, y - 4, o37_YoYo);
                    ob.sprite_index = s37_GunR;
                    ob.direction = 0;
                    ob.depth = depth;
                }
            }
            
            o37_Game.tDrops -= 1;
        }
        
        stunCount = 20;
    }
    
    if (canCheck)
    {
        if (room == rm37_Incremental2)
        {
            with (o37_Game)
            {
                scrSfx(soundPilotShootNope, 20);
                noAmmoCount = 60;
            }
        }
        else
        {
            canCheck = false;
            scrDrawTextBoxSplit(scrString("nothing_here"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                {
                    soundText = o37_Game.soundTextDefault;
                    soundNavi = o37_Game.soundTextNavi;
                }
                
                height = 48;
            }
        }
    }
}
else if (!instance_exists(oTextBox) && !canCheck)
{
    canCheck = true;
}
