if (o45__Game.state != 2)
{
    image_index -= image_speed;
    speed = 0;
    exit;
}

if (eng_intro < 150)
{
    scrGetInput(0);
    speed = 0;
    blink = 0;
    blinkToggle = true;
    
    if (eng_dialog <= 0)
        x = xstart;
    
    if (eng_intro == -1)
        eng_dialog = o45__Game.missionStatus.engle.failed ? -1 : 0;
    
    if (o45__Game.modeTransition > 0)
    {
        y = floor(camera_get_view_y(view_get_camera(0)) + 216 + 64);
        exit;
    }
    
    var _skipIntro = false;
    
    if (fire1pressed)
        _skipIntro = true;
    
    _skipIntro = false;
    
    if (_skipIntro && eng_intro < 105)
    {
        with (oTextBox)
            instance_destroy();
        
        eng_intro = 105;
    }
    
    if (y > ystart)
    {
        y = approach(y, ystart, 1);
        sprite_index = s45_pEngleWalk;
        image_index = room_height - (y div 12);
    }
    else
    {
        image_index -= image_speed;
    }
    
    if (!instance_exists(oTextBox))
    {
        var _bgmMute = false;
        
        if (y == ystart)
            sprite_index = s45_pEngleStand;
        
        eng_intro++;
        
        switch (eng_dialog)
        {
            case -1:
                if (eng_intro == 100)
                    scr45_DialogueBox(4, scrString("engle_mission_fail_intro"), true);
                
                break;
            
            case 0:
                if (eng_intro == 100)
                    scr45_DialogueBox(1, scrString("engle_mission1_intro_1"), true);
                
                if (eng_intro == 101)
                    scr45_DialogueBox(4, scrString("engle_mission1_intro_2"), true);
                
                if (eng_intro == 102)
                    scr45_DialogueBox(1, scrString("engle_mission1_intro_3"), true);
                
                if (eng_intro == 103)
                    scr45_DialogueBox(4, scrString("engle_mission1_intro_4"), true);
                
                break;
            
            case 1:
                if (eng_intro == 100)
                {
                    scr45_DialogueBox(4, scrString("engle_mission1_complete_1"), true);
                    _bgmMute = true;
                }
                
                if (eng_intro == 101)
                    scr45_DialogueBox(1, scrString("engle_mission1_complete_2"), true);
                
                if (eng_intro == 102)
                    scr45_DialogueBox(4, scrString("engle_mission1_complete_3"), true);
                
                if (eng_intro == 103)
                    scr45_DialogueBox(1, scrString("engle_mission1_complete_4"), true);
                
                break;
            
            case 2:
                if (eng_intro == 100)
                {
                    scr45_DialogueBox(4, scrString("engle_mission1_boss_1"), true);
                    _bgmMute = true;
                }
                
                if (eng_intro == 101)
                    scr45_DialogueBox(8, scrString("engle_mission1_boss_2"), true);
                
                if (eng_intro == 102 || (_skipIntro && !instance_exists(o45_ePsycow)))
                    instance_create(o45__Game.areaX + 384, o45__Game.areaY - 48, o45_ePsycow);
                
                if (eng_intro == 103 || _skipIntro)
                {
                    with (o45_ePsycow)
                    {
                        if (_skipIntro)
                            y = o45__Game.areaY + 40;
                        
                        if (y < (o45__Game.areaY + 40))
                        {
                            y += 1;
                            other.eng_intro = 102;
                        }
                    }
                }
                
                if (eng_intro == 105)
                    scr45_DialogueBox(9, scrString("engle_mission1_boss_3"), true);
                
                break;
            
            case 3:
                if (eng_intro == 100)
                {
                    scr45_DialogueBox(4, scrString("engle_mission1_complete_1"), true);
                    _bgmMute = true;
                }
                
                if (eng_intro == 101)
                    scr45_DialogueBox(1, scrString("engle_mission1_complete_2"), true);
                
                if (eng_intro == 102)
                    scr45_DialogueBox(4, scrString("engle_mission1_complete_3"), true);
                
                if (eng_intro == 103)
                    scr45_DialogueBox(1, scrString("engle_mission1_complete_4"), true);
                
                if (eng_intro == 104 || _skipIntro)
                {
                    o45__Game.state = 100;
                    o45__Game.miscCount = 160;
                }
                
                if (eng_intro >= 120)
                    eng_intro = 120;
                
                break;
            
            case 4:
                if (eng_intro == 100)
                    scr45_DialogueBox(3, scrString("engle_mission2_intro_1"), true);
                
                if (eng_intro == 101)
                    scr45_DialogueBox(4, scrString("engle_mission2_intro_2"), true);
                
                if (eng_intro == 102)
                    scr45_DialogueBox(1, scrString("engle_mission2_intro_3"), true);
                
                if (eng_intro == 135)
                    instance_create(x, o45__Game.areaY + 64, o45_engle_eHawkEscape);
                
                if (eng_intro == 149)
                {
                    with (o45_engle_eHawkEscape)
                    {
                        if (y > (o45__Game.areaY - 16))
                            other.eng_intro = 148;
                    }
                }
                
                break;
            
            default:
                eng_dialog = 0;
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
    
    if ((eng_dialog == 0 || eng_dialog == -1) && (eng_intro == 104 || _skipIntro))
        _bgmSet = 1;
    else if (eng_dialog == 4 && (eng_intro == 103 || _skipIntro))
        _bgmSet = 2;
    else if (eng_dialog == 2 && (eng_intro == 106 || _skipIntro))
        _bgmSet = 3;
    
    with (o45__Game)
    {
        if (!bgmTrig && _bgmSet != 0)
        {
            if (_bgmSet == 1)
            {
                scrSfx(soundMissionStart, 80, false, false);
                tBgm = tBgmMax;
                bgmQued = bgm45_modeGallery;
            }
            else if (_bgmSet == 2)
            {
                scrBGM(bgm45_modeGallery);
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

with (o45_eManiyak)
{
    if (state == -1 && other.sprite_index != s45_pEngleRoll)
    {
        other.blinkToggle = true;
        other.speed = 0;
        other.image_speed = 0;
        exit;
    }
}

if (instance_exists(oTextBox))
{
    speed = 0;
    sprite_index = s45_pEngleStand;
    exit;
}

comboCount = max(comboCount - 1, 0);

if (comboCount == 0)
    combo = 1;

invincibility = max(invincibility - 1, 0);

if (blink > 0)
    blink -= 1;
else
    blinkToggle = true;

if (sprite_index == s45_pEngleRoll)
    invincibility = 1;

if (o45__Game.hp <= 0 && !dead)
{
    dead = true;
    
    with (o45__Game)
        scrSfx(soundEngleDie, 80, false, false);
    
    combo = 0;
    comboCount = 0;
    invincibility = 50;
    blink = 50;
    holdingNade = false;
    sprite_index = s45_pEngleDie;
    image_speed = 0.2;
}

if (sprite_index == s45_pEngleDie || sprite_index == s45_pEngleDead)
{
    speed = 0;
    exit;
}

if ((sprite_index == s45_pEngleThrow && !holdingNade) || sprite_index == s45_pEngleStandUp)
{
    speed = 0;
    exit;
}

if (sprite_index == s45_pEngleRoll)
{
    if (speed > 0)
        speed -= 0.01;
    
    o45__pCrosshair.x = x;
    crossCount = crossCountMax;
    crossLockCount = 0;
    exit;
}

scrGetInput(0);

if (o45__Game.state != 2)
    exit;

if (crossCount == 0 || holdingNade)
{
    speed = 0;
    xVel = 0;
    yVel = 0;
    
    if (holdUp)
        yVel -= crossSpeed;
    else if (holdDown)
        yVel += crossSpeed;
    
    if (holdLeft)
        xVel -= crossSpeed;
    else if (holdRight)
        xVel += crossSpeed;
    
    if ((sqr(xVel) + sqr(yVel)) > sqr(crossSpeed))
    {
        xVel *= (2/3);
        yVel *= (2/3);
    }
    
    o45__pCrosshair.x += xVel;
    o45__pCrosshair.y += yVel;
    o45__pCrosshair.x = clamp(o45__pCrosshair.x, max(o45__Game.areaX + 8, x - 96), min((o45__Game.areaX + o45__Game.areaWidth) - 8, x + 96));
    crossDistX = abs(x - o45__pCrosshair.x);
}
else
{
    if (holdLeft)
    {
        direction = 180;
        speed = walkSpeed;
        faceLeft = true;
    }
    else if (holdRight)
    {
        direction = 0;
        speed = walkSpeed;
        faceLeft = false;
    }
    else
    {
        direction = 0;
        speed = 0;
        faceLeft = false;
    }
    
    if (speed > 0)
    {
        if (crossLockCount > 0)
        {
            o45__pCrosshair.x = x + crossXoff;
        }
        else if (abs(x - o45__pCrosshair.x) > crossDistX)
        {
            if (x < o45__pCrosshair.x)
                o45__pCrosshair.x = x + crossDistX;
            else
                o45__pCrosshair.x = x - crossDistX;
        }
    }
    
    o45__pCrosshair.x = clamp(o45__pCrosshair.x, max(o45__Game.areaX + 8, x - 96), min((o45__Game.areaX + o45__Game.areaWidth) - 8, x + 96));
    xVel = 0;
    yVel = 0;
    
    if (holdUp)
        yVel -= crossSpeed;
    else if (holdDown)
        yVel += crossSpeed;
    
    if ((sqr(xVel) + sqr(yVel)) > sqr(crossSpeed))
    {
        xVel *= (2/3);
        yVel *= (2/3);
    }
    
    o45__pCrosshair.x += xVel;
    o45__pCrosshair.y += yVel;
    crossDistX = abs(x - o45__pCrosshair.x);
}

var obj = instance_place(x, y, o45_eWNade);
var dimsum = instance_place(x, y, o45_eWDimSum);

if (holdingNade)
{
    holdingNadeCount++;
    
    if (sprite_index != s45_pEngleStandUp)
    {
        sprite_index = s45_pEngleThrow;
        image_index = 0;
        image_speed = 0;
    }
    
    if (holdingNadeCount > 160)
    {
        instance_create(x - 12, y - 8, o45_ExplosionGen);
        instance_create(x - 12, y - 8, o45_eBombRadius);
        o45__Game.hp = max(o45__Game.hp - 3, 0);
        combo = 0;
        comboCount = 0;
        invincibility = 50;
        blink = 50;
        alarm[11] = 1;
        holdingNade = false;
    }
    else if (fire1pressed)
    {
        with (o45__Game)
            scrSfx(soundEngleThrow, 50, false, false);
        
        sprite_index = s45_pEngleThrow;
        speed = 0;
        image_speed = 0.25;
        holdingNade = false;
        alarm[0] = 10;
    }
}
else if (fire1pressed && instance_exists(dimsum))
{
    sprite_index = s45_pEngleStandUp;
    speed = 0;
    image_speed = 0.1;
    
    with (o45__Game)
        scrSfx(soundLifeRefill, 70);
    
    if (o45__Game.hp == o45__Game.hpMax)
        scr45_GainScore(1, 100, x, y);
    else
        o45__Game.hp = min(o45__Game.hpMax, o45__Game.hp + 4);
    
    with (dimsum)
        instance_destroy();
}
else if (fire1pressed && instance_exists(obj))
{
    with (o45__Game)
        scrSfx(soundEnglePickUp, 50, false, false);
    
    sprite_index = s45_pEngleStandUp;
    speed = 0;
    image_speed = 0.1;
    holdingNade = true;
    holdingNadeCount = 0;
    
    with (obj)
        instance_destroy();
}
else if (fire1)
{
    if (crossCount > 0)
        crossCount -= 1;
    
    if (fireCount > 0)
    {
        fireCount -= 1;
    }
    else
    {
        with (o45__Game)
            scrSfx(soundEngleShot, 30);
        
        var tx = x;
        
        if (o45__pCrosshair.x < (x - 96))
            tx = x - 24;
        else if (o45__pCrosshair.x < (x - 64))
            tx = x - 12;
        else if (o45__pCrosshair.x > (x + 96))
            tx = x + 24;
        else if (o45__pCrosshair.x > (x + 64))
            tx = x + 12;
        
        with (instance_create(tx, y - 40, o45_pEngleShot))
            depth = other.depth + 1;
        
        fireCount = fireCountMax;
        
        if (fire1pressed)
        {
            if (crossCount == 0 || crossLockCount > 0)
            {
                crossLockCount = crossLockCountMax;
                crossXoff = o45__pCrosshair.x - x;
            }
        }
    }
}
else
{
    if (fire1released && crossCount == 0)
    {
        crossLockCount = crossLockCountMax;
        crossXoff = o45__pCrosshair.x - x;
    }
    
    if (crossLockCount > 0)
        crossLockCount -= 1;
    
    crossCount = crossCountMax;
    fireCount = 0;
}

if (fire2pressed && sprite_index != s45_pEngleRoll)
{
    with (o45__Game)
        scrSfx(soundEngleRoll, 50, false, false);
    
    invincibility = 1;
    speed = 4;
    sprite_index = s45_pEngleRoll;
    image_speed = 0.25;
    
    if (holdLeft)
    {
        faceLeft = true;
        direction = 180;
    }
    else if (holdRight)
    {
        faceLeft = false;
        direction = 0;
    }
    else if (direction == 180)
    {
        faceLeft = true;
        direction = 180;
    }
    else
    {
        faceLeft = false;
        direction = 0;
    }
    
    exit;
}

if (sprite_index != s45_pEngleStandUp)
{
    if (speed > 0)
    {
        sprite_index = s45_pEngleWalk;
        image_speed = 0.1;
    }
    else if (sprite_index != s45_pEngleThrow)
    {
        sprite_index = s45_pEngleStand;
    }
}
