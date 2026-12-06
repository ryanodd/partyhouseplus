if (o45__Game.state != 4)
    exit;

if (overheatCounter >= overheatMax)
{
    hp = 0;
    overheatCounter = 0;
}
else if (overheatCounter >= overheatThresh)
{
    if (flying)
        sprite_index = s45_pHuxFlyOverheat;
    else
        sprite_index = s45_pHuxOverheat;
    
    imageSpeed = 15;
}
else
{
    if (flying)
        sprite_index = s45_pHuxFly;
    else
        sprite_index = s45_pHux;
    
    imageSpeed = 30;
}

if (hux_intro < 150)
{
    var _camera = view_camera[0];
    scrGetInput(0);
    speed = 0;
    
    if (hux_intro == -1)
        hux_dialog = o45__Game.missionStatus.huxley.failed ? -1 : 0;
    
    if (o45__Game.modeTransition > 0)
    {
        x = camera_get_view_x(_camera) - 64;
        y = floor(camera_get_view_y(_camera) + (camera_get_view_height(_camera) * 0.6));
        z = 64;
        exit;
    }
    
    var _skipIntro = false;
    
    if (fire1pressed)
        _skipIntro = true;
    
    _skipIntro = false;
    
    if (_skipIntro && hux_intro < 105)
    {
        with (oTextBox)
            instance_destroy();
        
        hux_intro = 105;
    }
    
    if (hux_dialog <= 0 || hux_dialog == 3)
        x = lerp(x, camera_get_view_x(_camera) + 96, 0.1);
    else
        x = approach(x, camera_get_view_x(_camera) + ((hux_dialog == 1) ? 96 : (camera_get_view_width(_camera) * 0.5)), 2);
    
    y = approach(y, camera_get_view_y(_camera) + ((o45__Game.state == 100 || hux_dialog == 2) ? 196 : 128), 1);
    
    if (room == rm45_CyberOwls)
        sprite_index = s45_pHux;
    else if (room == rm45_CyberOwls2)
        sprite_index = s45_pHuxFly;
    
    zVel -= 0.5;
    z = max(z + zVel, 0);
    
    if (z == 0)
    {
        if (zVel < -2)
            zVel *= -0.5;
        else
            zVel = 0;
    }
    
    if (!instance_exists(oTextBox))
    {
        var _bgmMute = false;
        hux_intro++;
        
        switch (hux_dialog)
        {
            case -2:
                invincible = true;
                blinkCount = 120;
                alarm[2] = 120;
                
                if (zVel == 0)
                {
                    hux_intro = 150;
                    hp = hpMax;
                }
                
                break;
            
            case -1:
                if (hux_intro == 100)
                    scr45_DialogueBox(5, scrString("huxley_mission_fail_intro"), true);
                
                break;
            
            case 0:
                if (hux_intro == 100)
                    scr45_DialogueBox(5, scrString("huxley_mission1_intro_1"), true);
                
                if (hux_intro == 101)
                    scr45_DialogueBox(1, scrString("huxley_mission1_intro_2"), true);
                
                if (hux_intro == 102)
                    scr45_DialogueBox(5, scrString("huxley_mission1_intro_3"), true);
                
                break;
            
            case 1:
                if (hux_intro == 100)
                {
                    scr45_DialogueBox(5, scrString("huxley_mission1_boss_1"), true);
                    _bgmMute = true;
                }
                
                if (hux_intro == 101)
                    scr45_DialogueBox(10, scrString("huxley_mission1_boss_2"), true);
                
                break;
            
            case 2:
                if (hux_intro == 100)
                {
                    scr45_DialogueBox(5, scrString("huxley_mission1_complete_1"), true);
                    _bgmMute = true;
                }
                
                if (hux_intro == 101)
                    scr45_DialogueBox(1, scrString("huxley_mission1_complete_2"), true);
                
                if (hux_intro == 102)
                    scr45_DialogueBox(1, scrString("huxley_mission1_complete_3"), false);
                
                if (hux_intro == 103)
                    scr45_DialogueBox(5, scrString("huxley_mission1_complete_4"), true);
                
                if (hux_intro == 104 || _skipIntro)
                {
                    o45__Game.state = 100;
                    o45__Game.miscCount = 160;
                }
                
                if (hux_intro >= 120)
                {
                    if (x < (camera_get_view_x(_camera) + camera_get_view_width(_camera) + 32))
                        x += 2;
                    
                    hux_intro = 120;
                }
                
                break;
            
            case 3:
                if (hux_intro == 100)
                    scr45_DialogueBox(5, scrString("huxley_mission2_intro_1"), true);
                
                if (hux_intro == 101)
                    scr45_DialogueBox(5, scrString("huxley_mission2_intro_2"), false);
                
                break;
            
            case 4:
                if (hux_intro == 100)
                {
                    scr45_DialogueBox(5, scrString("huxley_mission2_complete_1"), true);
                    _bgmMute = true;
                }
                
                if (hux_intro == 101)
                    scr45_DialogueBox(3, scrString("huxley_mission2_complete_2"), true);
                
                if (hux_intro == 104 || _skipIntro)
                {
                    o45__Game.state = 102;
                    o45__Game.miscCount = 80;
                }
                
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
    
    if ((hux_dialog == 0 || hux_dialog == -1) && (hux_intro == 103 || _skipIntro))
        _bgmSet = 1;
    else if (hux_dialog == 3 && (hux_intro == 102 || _skipIntro))
        _bgmSet = 2;
    else if (hux_dialog == 1 && (hux_intro == 102 || _skipIntro))
        _bgmSet = 3;
    
    with (o45__Game)
    {
        if (!bgmTrig && _bgmSet != 0)
        {
            if (_bgmSet == 1)
            {
                scrSfx(soundMissionStart, 80, false, false);
                tBgm = tBgmMax;
                bgmQued = bgm45_modeShmup;
            }
            else if (_bgmSet == 2)
            {
                scrBGM(bgm45_modeShmup);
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

if (!visible || state == -99)
{
    image_index = 0;
    xVel *= 0.8;
    yVel *= 0.8;
    imageID = 6;
    x -= 2;
    exit;
}

if (hp == 0)
{
    direction = 180;
    speed = 1;
}
else
{
    speed = 0;
}

if ((fire2 && !place_meeting(x, y, o45_ShmupBlack)) || (place_meeting(x, y, o45_ShmupBlack) && !place_meeting(xprevious, y, o45_ShmupBlack)))
{
    if (fire2pressed && round(z) == 0 && !flying)
    {
        with (o45__Game)
            scrSfx(soundHuxleyJump, 50, false, false);
        
        zVel = 8;
    }
    
    if (zVel == 0 && z == 0)
        speedActive = 5;
}
else
{
    speedActive = 4;
}

if (!flying)
{
    z = max(z + zVel, 0);
    
    if (z == 0)
    {
        if (zVel < -5)
            zVel = 4;
        else
            zVel = 0;
    }
    else
    {
        zVel -= 0.6;
    }
}
else
{
    z += zVel;
    
    if (z <= 0)
    {
        if (z < -1)
            zVel += 0.3;
        else
            zVel *= 0.8;
        
        if (abs(zVel) < 2)
        {
            z = approach(z, 0, 1);
            zVel *= 0.8;
        }
    }
    else
    {
        zVel -= 1;
    }
    
    zVel = clamp(zVel, -2, 2);
}

with (o45_eToad)
{
    if (intro)
        exit;
}

if (fire1 && z == 0)
    speedMax = speedFocus;
else
    speedMax = speedActive;

if (o45__Game.hp > 0 && !stunned)
{
    xVel = approach(xVel, 0, 0.6);
    yVel = approach(yVel, 0, 0.8);
    scrGetInput(0);
    var accelerate = false;
    var acc = 1;
    
    if (holdUp)
    {
        currSpeed = approach(currSpeed, speedMax, acc);
        yVel -= currSpeed;
        accelerate = true;
        imageID = 2;
    }
    else if (holdDown)
    {
        currSpeed = approach(currSpeed, speedMax, acc);
        yVel += currSpeed;
        accelerate = true;
        imageID = 4;
    }
    else
    {
        imageID = 0;
    }
    
    if (holdLeft)
    {
        currSpeed = approach(currSpeed, speedMax, acc);
        xVel -= currSpeed;
        accelerate = true;
    }
    else if (holdRight)
    {
        currSpeed = approach(currSpeed, speedMax, acc);
        xVel += currSpeed;
        accelerate = true;
    }
    
    if (!accelerate)
        currSpeed = approach(currSpeed, 0, 0.1);
    
    xVel = clamp(xVel, -3 - (fire2 * 2), 3 + (fire2 * 2));
    yVel = clamp(yVel, -3 - (fire2 * 2), 3 + (fire2 * 2));
}
else
{
    xVel = approach(xVel, 0, 0.05);
    yVel = approach(yVel, 0, 0.05);
}

if (currSpeed > speedFocus && (sqr(xVel) + sqr(yVel)) > sqr(currSpeed))
{
    xVel *= sqrt(0.5);
    yVel *= sqrt(0.5);
}

x += xVel;
y += yVel;
var xview = camera_get_view_x(view_get_camera(0));
var yview = camera_get_view_y(view_get_camera(0));
var wview = 384;
var hview = 216;

if (x > ((xview + wview) - 32))
    x = (xview + wview) - 32;

if (x < (xview + 32))
    x = xview + 32;

if (y < (yview + 52))
    y = yview + 52;

if (y > ((yview + hview) - 8))
    y = (yview + hview) - 8;

if (fire1 && z == 0)
{
    if (firingDelay > 0)
    {
        firingDelay -= 1;
    }
    else
    {
        with (o45__Game)
            scrSfx(soundHuxleyShot, 30);
        
        var shot = instance_create(x + 28, y - z, o45_pHuxShot);
        shot.direction = 0;
        
        if (shotWiggle == 1)
            shot.y -= 4;
        else if (shotWiggle == 2)
            shot.y += 4;
        
        shotWiggle += 1;
        
        if (shotWiggle > 2)
            shotWiggle = 0;
        
        firingDelay = firingDelayMax;
        
        if (overheatCounter < overheatMax)
            overheatCounter += 1;
        
        if (overheatCounter == overheatThresh)
        {
            with (o45__Game)
                scrSfx(soundHuxleyOverheatWarn, 50, false, false);
        }
    }
}
else
{
    firingDelay = 0;
    
    if (overheatCounter > 0)
        overheatCounter -= 1;
}
