if (o45__Game.state != 3)
    exit;

var obj = -4;

if (gui_intro < 100)
{
    scrGetInput(0);
    
    if (o45__Game.modeTransition > 0)
        exit;
    
    respawn_view_x = camera_get_view_x(view_get_camera(0));
    respawn_view_y = camera_get_view_y(view_get_camera(0));
    
    if (gui_intro == -1)
        gui_dialog = o45__Game.missionStatus.guin.failed ? -1 : 0;
    
    var _skipIntro = false;
    
    if (fire1pressed)
        _skipIntro = true;
    
    _skipIntro = false;
    
    if (_skipIntro && gui_intro < 60)
    {
        with (oTextBox)
            instance_destroy();
        
        gui_intro = 60;
    }
    
    if (!instance_exists(oTextBox))
    {
        var _bgmMute = false;
        gui_intro++;
        
        switch (gui_dialog)
        {
            case -2:
                if (y > ((o45__Game.areaY + o45__Game.areaHeight) - 32) || place_meeting(x, y, obj_floor))
                    y--;
                
                break;
            
            case -1:
                if (gui_intro == 50)
                    scr45_DialogueBox(3, scrString("guin_mission_fail_intro"), true);
                
                break;
            
            case 0:
                if (gui_intro == 50)
                    scr45_DialogueBox(1, scrString("guin_mission1_intro_1"), true);
                
                if (gui_intro == 51)
                    scr45_DialogueBox(3, scrString("guin_mission1_intro_2"), true);
                
                if (gui_intro == 52)
                    scr45_DialogueBox(1, scrString("guin_mission1_intro_3"), true);
                
                if (gui_intro == 53)
                    scr45_DialogueBox(3, scrString("guin_mission1_intro_4"), true);
                
                break;
            
            case 1:
                if (gui_intro == 50)
                {
                    scr45_DialogueBox(3, scrString("guin_mission1_boss_1"), true);
                    _bgmMute = true;
                }
                
                if (gui_intro == 51)
                    scr45_DialogueBox(7, scrString("guin_mission1_boss_2"), true);
                
                if (gui_intro == 52)
                    scr45_DialogueBox(7, scrString("guin_mission1_boss_3"), false);
                
                break;
            
            case 2:
                if (gui_intro == 50)
                {
                    scr45_DialogueBox(3, scrString("guin_mission1_complete_1"), true);
                    _bgmMute = true;
                }
                
                if (gui_intro == 51)
                    scr45_DialogueBox(1, scrString("guin_mission1_complete_2"), true);
                
                if (gui_intro == 52)
                    scr45_DialogueBox(1, scrString("guin_mission1_complete_3"), false);
                
                if (gui_intro == 53)
                    scr45_DialogueBox(1, scrString("guin_mission1_complete_4"), false);
                
                if (gui_intro == 54 || _skipIntro)
                {
                    o45__Game.state = 100;
                    o45__Game.miscCount = 160;
                }
                
                if (gui_intro >= 55)
                    gui_intro = 56;
                
                break;
            
            case 3:
                if (gui_intro == 50)
                {
                    scr45_DialogueBox(3, scrString("guin_mission2_intro_1"), true);
                    _bgmMute = true;
                }
                
                if (gui_intro == 51)
                    scr45_DialogueBox(5, scrString("guin_mission2_intro_2"), true);
                
                if (gui_intro == 52)
                    scr45_DialogueBox(2, scrString("guin_mission2_intro_3"), true);
                
                if (gui_intro == 53)
                    scr45_DialogueBox(4, scrString("guin_mission2_intro_4"), true);
                
                if (gui_intro == 54)
                    scr45_DialogueBox(1, scrString("guin_mission2_intro_5"), true);
                
                if (gui_intro == 55)
                    scr45_DialogueBox(3, scrString("guin_mission2_intro_6"), true);
                
                break;
            
            case 4:
                if (gui_intro == 50)
                {
                    scr45_DialogueBox(3, scrString("guin_mission2_boss_1"), true);
                    _bgmMute = true;
                }
                
                if (gui_intro == 51)
                    scr45_DialogueBox(12, scrString("guin_mission2_boss_2"), true);
                
                if (gui_intro == 52)
                    scr45_DialogueBox(12, scrString("guin_mission2_boss_3"), false);
                
                break;
            
            case 5:
                if (gui_intro == 50)
                    scr45_DialogueBox(3, scrString("guin_mission2_boss_octavio_1"), true);
                
                if (gui_intro == 51)
                    scr45_DialogueBox(2, scrString("guin_mission2_boss_octavio_2"), true);
                
                if (gui_intro == 52)
                    scr45_DialogueBox(12, scrString("guin_mission2_boss_octavio_3"), true);
                
                break;
        }
        
        if (_bgmMute)
        {
            with (o45__Game)
            {
                muteBGM();
                bgmTrig = false;
            }
        }
    }
    
    var _bgmSet = 0;
    
    if ((gui_dialog == 0 || gui_dialog == -1) && (gui_intro == 54 || _skipIntro))
        _bgmSet = 1;
    else if (gui_dialog == 3 && (gui_intro == 56 || _skipIntro))
        _bgmSet = 2;
    else if (gui_dialog == 1 && (gui_intro == 53 || _skipIntro))
        _bgmSet = 3;
    else if (gui_dialog == 4 && (gui_intro == 53 || _skipIntro))
        _bgmSet = 3;
    
    with (o45__Game)
    {
        if (!bgmTrig && _bgmSet != 0)
        {
            if (_bgmSet == 1 || _bgmSet == 2)
            {
                scrSfx(soundMissionStart, 80, false, false);
                tBgm = tBgmMax;
                bgmQued = bgm45_modeStealth;
            }
            else if (_bgmSet == 3)
            {
                scrBGM(bgm45_boss);
            }
            
            bgmTrig = true;
        }
    }
    
    exit;
}

if (!visible)
{
    if (state == 103)
    {
        xVel = 0;
        yVel = 0;
        
        if (verify(oGame) && !oGame.fadeOut && oGame.sprite_index == sFadeBlack)
        {
            with (o45__Game)
                state = 1000;
            
            state = 104;
        }
    }
    
    exit;
}

with (o45__ItemTop)
{
    if (y != ystart)
        exit;
}

if (instance_exists(oTextBox))
{
    skipFrame = true;
    skipCount = 10;
    x = xprevious;
    y = yprevious;
    exit;
}

if (skipFrame)
{
    skipFrame = false;
    exit;
}

if (skipFrameCount > 0)
{
    skipFrameCount -= 1;
    exit;
}

if (o45__Game.state == 31 || o45__Game.modeTransition != 0)
    exit;

blink = max(blink - 1, 0);
stunCount = max(stunCount - 1, 0);

if (invincibility > 0)
    invincibility -= 1;

if (state == 100)
{
    xVel = 0;
    yVel = 0;
    exit;
}
else if (state == 101)
{
    xVel = 0;
    yVel = 0;
    
    if (verify(oGame) && !oGame.fadeOut && oGame.sprite_index == sFadeBlack)
        state = 0;
    
    exit;
}
else if (state == 102)
{
    xVel = 0;
    yVel = 0;
    
    if (verify(oGame) && !oGame.fadeOut && oGame.sprite_index == sFadeBlack)
        state = 0;
    
    exit;
}

if (o45__Game.state == -99)
{
    xVel = 0;
    yVel = 0;
    exit;
}

if (o45__Game.hp <= 0)
{
    xVel = 0;
    yVel = 0;
    x = clamp(x, o45__Game.areaX + 16, (o45__Game.areaX + o45__Game.areaWidth) - 16);
    y = clamp(y, o45__Game.areaY + 16, (o45__Game.areaY + o45__Game.areaHeight) - 16);
    
    if (place_meeting(x, y, obj_floor))
        speed = 0;
    
    if (moveCount < 100)
        speed = 0;
    
    if (moveCount > 0)
    {
        moveCount--;
    }
    else if (moveCount > -80)
    {
        moveCount--;
        sprite_index = s45_pTopDead;
        speed = 0;
        depth = 999999;
        alarm[10] = -1;
        
        with (o45_eHackoon)
        {
            x = approach(xprevious, xstart, 1);
            y = approach(yprevious, ystart, 1);
            path_end();
            speed = 0;
            
            if (x != xstart || y != ystart)
                other.moveCount = max(other.moveCount, -40);
        }
    }
    else
    {
        speed = 0;
        
        if ((o45__Game.recoveriesExtra + recoveries) > 0)
        {
            with (o45__Game)
                scrSfx(soundRevive, 70);
            
            if (!instance_exists(o45_HackSquare) && !instance_exists(o45_eHackoon) && !instance_exists(o45_eHawk))
            {
                with (o45__Game)
                    scr45_MissionReset(true);
            }
            else
            {
                with (instance_place(x, y, o45_HackSquare))
                {
                    if (active)
                        event_user(0);
                }
                
                with (instance_place(x, y, o45_eGuardTop))
                {
                    instance_destroy();
                    
                    for (var i = 0; i < 4; i++)
                    {
                        with (instance_create(x, y, oFX_CloudPuff))
                        {
                            direction = i * 90;
                            speed = 3;
                            depth = -200;
                            friction = 0.1;
                        }
                    }
                }
            }
            
            if (o45__Game.recoveriesExtra > 0)
                o45__Game.recoveriesExtra--;
            else
                recoveries--;
            
            o45__Game.deaths += 1;
            o45__Game.missionDeaths += 1;
            o45__Game.hp = o45__Game.hpMax;
            x = respawn_x;
            y = respawn_y;
            set_view(respawn_view_x, respawn_view_y);
            state = 0;
            invincibility = 120;
            blink = 80;
            alarm[11] = 4;
            speed = 0;
            sprite_index = s45_pTopR;
            faceLeft = false;
            
            if (x > ((o45__Game.areaX + o45__Game.areaWidth) - 64))
            {
                sprite_index = s45_pTopR;
                faceLeft = true;
            }
            else if (y > ((o45__Game.areaY + o45__Game.areaHeight) - 64))
            {
                sprite_index = s45_pTopU;
            }
            else if (y < (o45__Game.areaY + 64))
            {
                sprite_index = s45_pTopD;
            }
            
            if (instance_exists(o45_eHawk))
            {
                gui_intro = 0;
                gui_dialog = -2;
            }
            
            with (instance_create(x, y - 16, o45_Alert))
                sprite_index = s45_OwlMedal;
            
            cashOutRoom = true;
        }
        else if (o45__Game.state != o45__Game.GAMESTATE_GAME_OVER)
        {
            scr45_MissionFail();
            invincibility = 999;
            
            with (o45__EnemyTop)
            {
                if (mode == 10)
                    mode = 11;
            }
        }
    }
    
    exit;
}

xVel = 0;
yVel = 0;
scrGetInput(0);

if (skipFrame)
{
    skipFrame = false;
    exit;
}

if (skipCount > 0)
{
    skipCount -= 1;
    exit;
}

var accelerate = false;

if (stunCount > 0)
{
    holdLeft = false;
    holdRight = false;
    holdUp = false;
    holdDown = false;
}

if (holdUp && holdRight)
{
    faceLeft = false;
    
    if (sprite_index == s45_pTopD)
        sprite_index = s45_pTopU;
}
else if (holdUp && holdLeft)
{
    faceLeft = true;
    
    if (sprite_index == s45_pTopD)
        sprite_index = s45_pTopU;
}
else if (holdDown && holdLeft)
{
    faceLeft = true;
    
    if (sprite_index == s45_pTopU)
        sprite_index = s45_pTopD;
}
else if (holdDown && holdRight)
{
    faceLeft = false;
    
    if (sprite_index == s45_pTopU)
        sprite_index = s45_pTopD;
}
else if (holdUp)
{
    faceLeft = false;
    direction = 90;
    sprite_index = s45_pTopU;
}
else if (holdLeft)
{
    faceLeft = true;
    direction = 180;
    sprite_index = s45_pTopR;
}
else if (holdDown)
{
    faceLeft = false;
    direction = 270;
    sprite_index = s45_pTopD;
}
else if (holdRight)
{
    faceLeft = false;
    direction = 0;
    sprite_index = s45_pTopR;
}

if (holdUp)
{
    currSpeed = walkSpeed;
    yVel -= currSpeed;
    accelerate = true;
}
else if (holdDown)
{
    currSpeed = walkSpeed;
    yVel += currSpeed;
    accelerate = true;
}

if (holdLeft)
{
    faceLeft = true;
    currSpeed = walkSpeed;
    xVel -= currSpeed;
    accelerate = true;
}
else if (holdRight)
{
    faceLeft = false;
    currSpeed = walkSpeed;
    xVel += currSpeed;
    accelerate = true;
}

if (holdUp)
    direction = 90;
else if (holdDown)
    direction = 270;
else if (holdLeft)
    direction = 180;
else if (holdRight)
    direction = 0;

if (!accelerate)
    currSpeed = 0;

if ((sqr(xVel) + sqr(yVel)) > sqr(currSpeed))
{
    xVel *= sqrt(0.5);
    yVel *= sqrt(0.5);
}

if (place_meeting(x + xVel, y + yVel, o45_DoorRed))
{
    if (o45__Game.cardRed == 1)
    {
        with (o45__Game)
            scrSfx(soundDoorUnlock, 70, false, false);
        
        scrDrawTextBox("", scrString("guin_red_door_open"), "");
        
        with (instance_place(x + xVel, y + yVel, o45_DoorRed))
            opened = true;
    }
    else
    {
        scrDrawTextBox("", scrString("guin_red_door_locked"), "");
    }
    
    yVel = 0;
    xVel = 0;
    exit;
}

if (place_meeting(x + xVel, y + yVel, o45_DoorGreen))
{
    if (o45__Game.cardGreen == 1)
    {
        with (o45__Game)
            scrSfx(soundDoorUnlock, 70, false, false);
        
        scrDrawTextBox("", scrString("guin_green_door_open"), "");
        
        with (instance_place(x + xVel, y + yVel, o45_DoorGreen))
            opened = true;
    }
    else
    {
        scrDrawTextBox("", scrString("guin_green_door_locked"), "");
    }
    
    yVel = 0;
    xVel = 0;
    exit;
}

if (place_meeting(x + xVel, y + yVel, o45_DoorBlue))
{
    if (o45__Game.cardBlue == 1)
    {
        with (o45__Game)
            scrSfx(soundDoorUnlock, 70, false, false);
        
        scrDrawTextBox("", scrString("guin_blue_door_open"), "");
        
        with (instance_place(x + xVel, y + yVel, o45_DoorBlue))
            opened = true;
    }
    else
    {
        scrDrawTextBox("", scrString("guin_blue_door_locked"), "");
    }
    
    yVel = 0;
    xVel = 0;
    exit;
}

obj = instance_place(x + xVel, y + yVel, o45_Terminal);

if (verify(obj))
{
    if (room == rm45_CyberOwls && !obj.metaTerminal)
    {
        if (o45__Game.spotlightsOn)
        {
            scrDrawTextBoxSplit(scrString("guin_hack_lights"));
            o45__Game.spotlightsOn = false;
        }
        else
        {
            scrDrawTextBox("", scrString("guin_hack_done"), "");
        }
    }
    else
    {
        obj.activate = true;
        obj.activator = id;
    }
    
    yVel = 0;
    xVel = 0;
    exit;
}

var _xo = x;
var _yo = y;
hsf += xVel;
vsf += yVel;
var h = hsf & -1;
var v = vsf & -1;
x += h;
y += v;
hsf -= h;
vsf -= v;

if (place_meeting(x, y, obj_floor) || place_meeting(x, y, o45_BreakCrateTop))
{
    if (xVel != 0)
    {
        if (!place_meeting(_xo, y, obj_floor) && !place_meeting(_xo, y, o45_BreakCrateTop))
            x = _xo;
    }
    
    if (place_meeting(x, y, obj_floor) || place_meeting(x, y, o45_BreakCrateTop))
    {
        if (yVel != 0)
        {
            if (!place_meeting(x, _yo, obj_floor) && !place_meeting(x, _yo, o45_BreakCrateTop))
                y = _yo;
        }
        
        if (place_meeting(x, y, obj_floor) || place_meeting(x, y, o45_BreakCrateTop))
        {
            if (xVel != 0 && yVel != 0)
            {
                x = _xo;
                y = _yo;
            }
        }
    }
    
    if (xVel != 0 && x == _xo)
    {
        if (!place_meeting(x + sign(xVel), y, obj_floor) && !place_meeting(x + sign(xVel), y, o45_BreakCrateTop))
            x += sign(xVel);
    }
    
    if (yVel != 0 && y == _yo)
    {
        if (!place_meeting(x, y + sign(yVel), obj_floor) && !place_meeting(x, y + sign(yVel), o45_BreakCrateTop))
            y += sign(yVel);
    }
}

if (o45__Game.hp <= 0)
    exit;

if (!scrOnScreenEx(0))
{
    var getScore = false;
    var _areaLeaving = o45__Game.currArea;
    
    if (room == rm45_CyberOwls)
        getScore = scr45_MoveArea(0);
    else if (room == rm45_CyberOwls2)
        getScore = scr45_MoveArea(1);
    
    if (getScore)
    {
        if (o45__Game.sneakList == -1)
            o45__Game.sneakList = ds_list_create();
        
        if ((ds_list_find_index(o45__Game.sneakList, o45__Game.currArea) == -1 && ds_list_find_index(o45__Game.sneakList, _areaLeaving) == -1) || cashOutRoom == true)
        {
            ds_list_add(o45__Game.sneakList, _areaLeaving);
            
            if (o45__Game.spotted < 0)
            {
                scr45_GainScore(2, o45__Game.guinScoreMax - (floor(o45__Game.guinScoreMax / 2) * o45__Game.spotted));
            }
            else if (o45__Game.spotted == 0)
            {
                scr45_GainScore(2, o45__Game.guinScoreMax);
            }
            else if (o45__Game.spotted == 1)
            {
                scr45_GainScore(2, floor(o45__Game.guinScoreMax / 2));
            }
            else
            {
            }
            
            cashOutRoom = false;
        }
        
        exit;
    }
}

if (fire1pressed)
{
    var dir = 0;
    
    if (sprite_index == s45_pTopU)
        dir = 90;
    else if (sprite_index == s45_pTopR && faceLeft)
        dir = 180;
    else if (sprite_index == s45_pTopD)
        dir = 270;
    
    if (o45__Game.currItem == 0 && o45__Game.tranqs > 0)
    {
        with (o45__Game)
        {
            scrSfx(soundGuinShotDart, 40, false, false);
            tranqs--;
        }
        
        if (sprite_index == s45_pTopU)
        {
            obj = scrCreateBullet(o45_pBulletTop, x, y - 16, dir, -1, -1, bulletSpeed);
            obj.sprite_index = s45_pTranqTop;
            obj.tranq = true;
        }
        else if (sprite_index == s45_pTopD)
        {
            obj = scrCreateBullet(o45_pBulletTop, x, y + 16, dir, -1, -1, bulletSpeed);
            obj.sprite_index = s45_pTranqTop;
            obj.tranq = true;
        }
        else if (sprite_index == s45_pTopR)
        {
            if (faceLeft)
            {
                obj = scrCreateBullet(o45_pBulletTop, x - 16, y, dir, -1, -1, bulletSpeed);
                obj.sprite_index = s45_pTranqTop;
                obj.tranq = true;
            }
            else
            {
                obj = scrCreateBullet(o45_pBulletTop, x + 16, y, dir, -1, -1, bulletSpeed);
                obj.sprite_index = s45_pTranqTop;
                obj.tranq = true;
            }
        }
    }
    else if (o45__Game.currItem == 1 && o45__Game.bullets > 0)
    {
        with (o45__Game)
        {
            scrSfx(soundGuinShotPistol, 40, false, false);
            bullets--;
        }
        
        if (sprite_index == s45_pTopU)
        {
            obj = scrCreateBullet(o45_pBulletTop, x, y - 16, dir, -1, -1, bulletSpeed);
        }
        else if (sprite_index == s45_pTopD)
        {
            obj = scrCreateBullet(o45_pBulletTop, x, y + 16, dir, -1, -1, bulletSpeed);
        }
        else if (sprite_index == s45_pTopR)
        {
            if (faceLeft)
                obj = scrCreateBullet(o45_pBulletTop, x - 16, y, dir, -1, -1, bulletSpeed);
            else
                obj = scrCreateBullet(o45_pBulletTop, x + 16, y, dir, -1, -1, bulletSpeed);
        }
        
        with (o45__EnemyTop)
        {
            if ((mode == 0 || mode == 11 || mode == 8) && sleepCount == 0)
            {
                if (scrOnScreenEx(16))
                {
                    path_end();
                    pursuePointX = o45__pTop.x;
                    pursuePointY = o45__pTop.y;
                    mode = 8;
                    moveCount = 60;
                    speed = 0;
                    state = 0;
                    image_speed = 0.2;
                    alarm[1] = spotTime;
                }
            }
        }
    }
    else if (o45__Game.currItem == 2 && o45__Game.grenades > 0)
    {
        with (o45__Game)
        {
            scrSfx(soundGuinThrow, 40, false, false);
            grenades--;
        }
        
        obj = instance_create(x, y, o45_pNadeTop);
        obj.direction = direction;
        obj.speed = 2;
        obj.z = -12;
        obj.zVel = -4;
    }
    else if (o45__Game.currItem == 3 && o45__Game.stunNades > 0)
    {
        with (o45__Game)
        {
            scrSfx(soundGuinThrow, 40, false, false);
            stunNades--;
        }
        
        obj = instance_create(x, y, o45_pNadeTop);
        obj.sprite_index = s45_StunTop;
        obj.stun = true;
        obj.direction = direction;
        obj.speed = 2;
        obj.z = -12;
        obj.zVel = -4;
    }
    else
    {
        with (o45__Game)
            scrSfx(soundGuinNoAmmo, 30, false, false);
    }
    
    stunCount = 10;
}

if (fire2pressed)
{
    with (o45__Game)
    {
        scrSfx(soundGuinItemCycle, 20);
        currItem = nextItem;
        nextItem = currItem + 1;
        
        if (nextItem == 2 && grenades == 0)
            nextItem += 1;
        
        if (nextItem == 3 && stunNades == 0)
            nextItem = 0;
        
        if (nextItem > 3)
            nextItem = 0;
    }
}

if (fire2)
{
    walkSpeed = 1;
    image_speed = 0.1;
    
    if (swapTimer < 100)
        swapTimer += 1;
}
else
{
    image_speed = 0.2;
    walkSpeed = 2;
    swapTimer = 0;
}
