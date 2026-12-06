if (!instance_exists(o19_Mas))
    exit;

if (!swimActive)
    exit;

var current = instance_place(x, y, o19_Current);

if (verify(current))
{
    cspeed += (0.05 * current.dir);
    
    if (current.dir == -1)
    {
        if (cspeed < -0.4)
            cspeed = -0.4;
    }
    else if (cspeed > 0.4)
    {
        cspeed = 0.4;
    }
}
else
{
    if (cspeed < 0)
        cspeed += ret;
    else if (cspeed > 0)
        cspeed -= ret;
    
    if (abs(cspeed) < 0.05)
        cspeed = 0;
}

if (inputDly != -1)
{
    if (inputDly)
    {
        inputDly--;
    }
    else
    {
        inputDly = -1;
        inputActive = true;
    }
}

if (inputActive)
    scrGetInput(0);

if (iFrames > 0)
    iFrames--;

if (godMode)
{
    if (holdLeft)
    {
        xx -= 4;
        x = xx;
    }
    
    if (holdRight)
    {
        xx += 4;
        x = xx;
    }
    
    if (holdUp)
    {
        yy -= 4;
        y = yy;
    }
    
    if (holdDown)
    {
        yy += 4;
        y = yy;
    }
}

if (holdLeft)
{
    if (xspeed > 0)
        xspeed *= 0.97;
    
    xspeed -= acc;
    facedir = 2;
    xface = -1;
}
else if (holdRight)
{
    if (xspeed < 0)
        xspeed *= 0.97;
    
    xspeed += acc;
    facedir = 0;
    xface = 1;
}

xspeed = clamp(xspeed, -speedmax, speedmax);

if (xspeed != 0)
{
    var xmov = 1;
    
    if (xspeed < 0)
        xmov = -1;
    
    if (place_meeting(x + xmov, y, oBlockPar))
    {
        if (!place_meeting(x + xmov, y - 1, oBlockPar))
        {
            y -= 1;
            yy = y;
        }
        else if (!place_meeting(x + xmov, y + 1, oBlockPar))
        {
            y += 1;
            yy = y;
        }
        else
        {
            xspeed *= 0.86;
        }
    }
    
    if (!holdLeft && !holdRight)
    {
        if (xspeed < 0)
            xspeed += ret;
        else if (xspeed > 0)
            xspeed -= ret;
        
        if (xspeed > speedmax)
            xspeed = speedmax;
        else if (xspeed < -speedmax)
            xspeed = -speedmax;
        
        if (abs(xspeed) < 0.05)
            xspeed = 0;
    }
}

if (holdUp)
{
    if (yspeed > 0)
        yspeed *= 0.97;
    
    yspeed -= acc;
    facedir = 1;
    yface = -1;
}
else if (holdDown)
{
    if (yspeed < 0)
        yspeed *= 0.97;
    
    yspeed += acc;
    facedir = 3;
    yface = 1;
}

yspeed = clamp(yspeed, -speedmax, speedmax);

if (yspeed != 0)
{
    var ymov = 1;
    
    if (yspeed < 0)
        ymov = -1;
    
    if (place_meeting(x, y + ymov, oBlockPar))
    {
        if (!place_meeting(x - 1, y + ymov, oBlockPar))
        {
            x -= 1;
            xx = x;
        }
        else if (!place_meeting(x + 1, y + ymov, oBlockPar))
        {
            x += 1;
            xx = x;
        }
        else
        {
            yspeed *= 0.86;
        }
    }
    
    if (!holdUp && !holdDown)
    {
        if (yspeed < 0)
            yspeed += ret;
        else if (yspeed > 0)
            yspeed -= ret;
        
        if (yspeed > speedmax)
            yspeed = speedmax;
        else if (yspeed < -speedmax)
            yspeed = -speedmax;
        
        if (abs(yspeed) < 0.05)
            yspeed = 0;
    }
}

if (!(xspeed == 0 && yspeed == 0 && cspeed == 0))
{
    scrMovX(xspeed);
    scrMovY(yspeed + cspeed);
    o19_Mas.tSpawn--;
    
    if (global.g19_pearlCount > 0)
    {
        for (var i = 40; i > 0; i--)
        {
            xPearl[i] = xPearl[i - 1];
            yPearl[i] = yPearl[i - 1];
        }
        
        xPearl[0] = x;
        yPearl[0] = y;
    }
    
    if (misty)
    {
        if (global.g19_misty-- <= 0)
        {
            misty = false;
            mySprite = 0;
            sprite_index = sLizard[mySprite][mySpriteSub];
        }
    }
}

if (holdUp)
{
    if (holdLeft || holdRight)
    {
        mySpriteSub = 1;
        sprite_index = sLizard[mySprite][mySpriteSub];
        image_speed = 1/15;
        yOffset = 0;
    }
    else
    {
        mySpriteSub = 0;
        sprite_index = sLizard[mySprite][mySpriteSub];
        image_speed = 1/15;
        yOffset = -2;
    }
}
else if (holdDown)
{
    if (holdLeft || holdRight)
    {
        mySpriteSub = 3;
        sprite_index = sLizard[mySprite][mySpriteSub];
        image_speed = 1/15;
        yOffset = 0;
    }
    else
    {
        mySpriteSub = 4;
        sprite_index = sLizard[mySprite][mySpriteSub];
        image_speed = 1/15;
        yOffset = 2;
    }
}
else if (holdLeft || holdRight)
{
    mySpriteSub = 2;
    sprite_index = sLizard[mySprite][mySpriteSub];
    image_speed = 1/15;
    yOffset = 0;
}

if (tBubble++ >= 360)
{
    tBubble = scrChoose(0, 60, 90);
    instance_create((x - 4) + (10 * xface), y - 6, o19_BubbleFx);
}

var emblem = instance_place(x, y, o19_Emblem);

if (verify(emblem))
{
    scrSfx(o19_Mas.soundGetEmblem, 80);
    global.g19_emblem[emblem.num] = true;
    
    with (o19_Mas)
        screenShake = 16;
    
    with (emblem)
    {
        repeat (4)
            instance_create(x + scrIRandomRange(-24, 24), y + scrIRandomRange(-16, 0), o19_BubbleFx);
        
        instance_destroy();
    }
}

if (iFrames == 0 && !godMode)
{
    var spikes = instance_place(x, y, o19_SpikesLo);
    
    if (verify(spikes))
    {
        xspeed *= 0.5;
        yspeed = spikes.yPush;
        scr19_PlayerMapDamage(-1);
    }
    
    enemy = instance_place(x, y, o19__enemyPar);
    
    if (verify(enemy))
    {
        xspeed = 0;
        yspeed = 0;
        swimActive = false;
        inputActive = false;
        
        with (o19_Mas)
        {
            scrSfx(soundMapEnemyContact, 79);
            eSetCurr = other.enemy.spawnSet;
            scr19_EnemySetLoad(eSetCurr);
            scr19_BattleRefresh();
            
            for (var i = 0; i < 3; i++)
            {
                lifePre[i] = global.g19_life[i];
                tDamageFeedback[i] = 0;
            }
            
            battleState = 90;
            state = 2;
        }
        
        o19_Mas.trnSprt[0] = sprite_index;
        o19_Mas.trnImg[0] = image_index;
        o19_Mas.trnX[0] = x;
        o19_Mas.trnY[0] = y;
        o19_Mas.trnFace[0] = xface;
        o19_Mas.trnSprt[1] = enemy.sprite_index;
        o19_Mas.trnImg[1] = enemy.image_index;
        o19_Mas.trnX[1] = enemy.x;
        o19_Mas.trnY[1] = enemy.y;
        o19_Mas.trnFace[1] = enemy.face;
        o19_Mas.trnFaceY[1] = enemy.faceY;
        o19_Mas.trnRot[1] = enemy.sRotation;
        o19_Mas.bossBattle = false;
        
        if (enemy.object_index == o19_bossMap01)
        {
            o19_Mas.bossBattle = true;
            o19_Mas.xBattleBG = 0;
            o19_Mas.yBattleBG = 432;
        }
        else if (enemy.object_index == o19_bossMap02)
        {
            o19_Mas.bossBattle = true;
            o19_Mas.xBattleBG = 384;
            o19_Mas.yBattleBG = 432;
        }
        
        with (enemy)
            instance_destroy();
        
        with (o19_bullet1)
            instance_destroy();
        
        with (o19_enemyMap01)
            instance_destroy();
        
        with (o19_enemyMap04)
            instance_destroy();
        
        with (o19_enemyMap06)
            instance_destroy();
        
        with (o19_enemyMap08)
            instance_destroy();
        
        with (o19_enemyMap11)
        {
            if (state == 0)
                t = 0;
            else
                instance_destroy();
        }
        
        with (o19__allPar)
            active = false;
        
        exit;
    }
}

if (fire2pressed)
{
    scrInputClear();
    
    with (o19__allPar)
        active = false;
    
    swimActive = false;
    inputActive = false;
    
    with (o19_Mas)
    {
        scrInputClear();
        tMenuDly = 10;
        swimState = 10;
    }
    
    var cSwitch = instance_place(x, y, o19_Lever);
    var cChest = instance_place(x, y, o19_Chest);
    var cProp = instance_place(x, y, o19_bgProp);
    
    if (cSwitch)
    {
        scrSfx(o19_Mas.soundTextbox, 30);
        
        if (cSwitch.state == 0)
        {
            cSwitch.state = 1;
            
            with (o19_Mas)
                textBox = scr19_BGText("bg_flick_switch");
        }
        else
        {
            with (o19_Mas)
                textBox = scr19_BGText("bg_switch_done");
        }
    }
    else if (cChest)
    {
        if (cChest.state == 0)
        {
            if (o19_Mas.bgmMode == 0)
                scrBGM(bgm19_stingTreasure, false);
            
            cChest.state = 1;
            cChest.image_index = 1;
            cChest.visible = true;
            var chestContent = cChest.type[cChest.num];
            
            switch (chestContent)
            {
                case "ITEM":
                    with (o19_Mas)
                        textBox = scr19_BGText("bg_found_pearl");
                    
                    break;
                
                case "CASH":
                    o19_Mas.textBoxLines = 1;
                    o19_Mas.textBox[0] = scrStringVal("you_found_x", "%" + string(cChest.value[cChest.num]));
                    o19_Mas.drawCoin = true;
                    break;
                
                case "RELIC":
                    o19_Mas.relicRewardType = cChest.value[cChest.num];
                    o19_Mas.textBoxLines = 1;
                    o19_Mas.textBox[0] = scrStringVal("you_found_x", "%");
                    o19_Mas.drawRelic = true;
                    break;
            }
        }
        else
        {
            scrSfx(o19_Mas.soundTextbox, 30);
            
            with (o19_Mas)
                textBox = scr19_BGText("bg_its_empty");
        }
    }
    else if (cProp)
    {
        scrSfx(o19_Mas.soundTextbox, 30);
        var pLines = cProp.textBoxLines;
        o19_Mas.textBoxLines = pLines;
        
        for (var i = 0; i < pLines; i++)
            o19_Mas.textBox[i] = cProp.strProp[i];
    }
    else
    {
        scrSfx(o19_Mas.soundTextbox, 30);
        
        with (o19_Mas)
            textBox = scr19_BGText("bg_nothing");
    }
}
else if (fire1pressed)
{
    if (o19_Mas.bgmMode == 0)
        scrBGM(bgm19_inventory);
    
    scrInputClear();
    
    with (o19__allPar)
        active = false;
    
    swimActive = false;
    inputActive = false;
    
    with (o19_Mas)
    {
        scrInputClear();
        tMenuDly = 10;
        t = 0;
        xface = other.xface;
        subMenu = 0;
        menuSel = 0;
        pageInit = false;
        pageLen = -1;
        swimState = 20;
    }
}

var lizDepth = floor(y / 16) * 10;

if (room == rm19_divers02)
    lizDepth += 1120;
else if (room == rm19_divers03 || room == rm19_divers06 || room == rm19_divers07 || room == rm19_divers08)
    lizDepth += 2080;
else if (room == rm19_divers04)
    lizDepth += 150;
else if (room == rm19_divers05)
    lizDepth += 480;

with (o19_Mas)
{
    currDepth = clamp(lizDepth, 0, seaDepth);
    currDepth = abs(currDepth);
    global.g19_maxDepth = max(currDepth, global.g19_maxDepth);
}
