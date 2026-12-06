if (state == 0)
{
    if (tWarp > 1)
    {
        tWarp *= 0.9;
    }
    else
    {
        scrBGM(bgm08_boss);
        
        for (var i = 0; i < 2; i++)
        {
            var _x = (x - 128) + (256 * i);
            var _y = y + 96;
            node[i] = instance_create(_x, _y, o08_boss01b);
            node[i].sprite_index = s08_boss05c;
        }
        
        z = 60;
        state = 10;
    }
    
    scr08_perspective();
}

if (state < 10)
    exit;

if (tUfoAnim++ >= 47)
    tUfoAnim = 0;

if (xState == 0)
{
    if (xMove)
    {
        if (t++ == 60)
        {
            t = 0;
            
            while (xPos == xPosPre)
                xPos = scrChoose(32, 96, 160);
            
            xPosPre = xPos;
            
            if (x > xPos)
                xDir = -1;
            else
                xDir = 1;
            
            xState = 1;
        }
    }
}
else if (xState == 1)
{
    if (xDir == -1)
    {
        if (x > xPos)
        {
            xsp -= 0.01;
            x += xsp;
        }
        else
        {
            x = xPos;
            xsp = 0;
            xState = 0;
        }
    }
    else if (x < xPos)
    {
        xsp += 0.01;
        x += xsp;
    }
    else
    {
        x = xPos;
        xsp = 0;
        xState = 0;
    }
}

ySin = scrWrap(ySin + 2, 360);
ysp = dsin(ySin);
y += ysp;

for (var i = 0; i < 2; i++)
{
    if (instance_exists(node[i]))
    {
        var xnn = (x - 128) + (256 * i);
        var ynn = y + 96;
        
        if (node[i].x < (xnn - 12))
            nxspd[i] += 0.03;
        else if (node[i].x > (xnn + 12))
            nxspd[i] -= 0.03;
        else
            nxspd[i] *= 0.92;
        
        if (node[i].y < (ynn - 12))
            nyspd[i] += 0.03;
        else if (node[i].y > (ynn + 12))
            nyspd[i] -= 0.03;
        else
            nyspd[i] *= 0.92;
        
        node[i].x = node[i].x + nxspd[i];
        node[i].y = node[i].y + nyspd[i];
    }
}

if (state == 10)
{
    if (tAtt++ >= 150)
    {
        tAtt = 0;
        var stateNext;
        
        if (life > 105)
            stateNext = scrChoose(20, 30, 40);
        else
            stateNext = 110;
        
        if (life > 105 && global.gv08_debugMax)
            stateNext = 40;
        
        if (stateNext == 20)
        {
            with (o08_Mas)
                scrSfx(soundBoss5OpenMouth, 65);
            
            nonCollision = false;
            image_index = 2 + iimg;
            image_speed = 1/3;
            state = 20;
        }
        else if (stateNext == 30)
        {
            var nn = scrChoose(0, 1);
            
            if (instance_exists(node[nn]))
            {
                node[nn].image_speed = 1/3;
                node[nn].state = 1;
            }
        }
        else if (stateNext == 40)
        {
            with (o08_Mas)
                scrSfx(soundBoss5OpenMouth, 65);
            
            nonCollision = false;
            image_index = 2 + iimg;
            image_speed = 1/3;
            state = 40;
        }
        else if (stateNext == 110)
        {
            with (o08_Mas)
                scrSfx(soundBoss5HealLoop, 70, true);
            
            fireballActive = false;
            xMove = false;
            tHeal = 5;
            
            for (var i = 0; i < 3; i++)
                dirHeal[i] = scrIRandom(23) * 15;
            
            state = 110;
        }
    }
}
else if (state == 20)
{
    if (tAtt++ >= 12)
    {
        tAtt = 0;
        var enm = instance_create(x, y, o08_enemy18);
        enm.xAim = 16 + (scrIRandom(5) * 32);
        enm.yAim = 16 + (scrIRandom(3) * 32);
        
        if (step++ >= 8)
        {
            step = 0;
            state++;
        }
    }
}
else if (state == 21)
{
    if (tAtt++ >= 240)
    {
        tAtt = 0;
        nonCollision = true;
        image_index = iimg;
        image_speed = 0.08333333333333333;
        state = 10;
    }
}
else if (state == 40)
{
    if (tAtt++ >= 120)
    {
        tAtt = 0;
        nonCollision = true;
        image_index = iimg;
        image_speed = 0.08333333333333333;
        state = 10;
    }
}
else if (state == 110)
{
    if (tHeal-- <= 2)
    {
        tHeal = 7;
        
        for (var i = 0; i < 3; i++)
            dirHeal[i] = scrIRandom(23) * 15;
    }
    
    if (iimg == 4)
    {
        if (life > 140)
        {
            iimg = 0;
            image_index -= 4;
            
            if (image_index >= 4 || image_index < 0)
                image_index = 0;
        }
    }
    
    if (tAtt++ >= 2)
    {
        tAtt = 0;
        var _x = xP + scrIRandomRange(-32, 32);
        var _y = yP + scrIRandomRange(-32, 32);
        var fxx = scrFX(s08_Sparkle, 1/3, _x, _y);
        fxx.depth = depth - 1;
        
        if (life < 180)
        {
            life++;
            lifeP = life;
        }
        else
        {
            with (o08_Mas)
                mute(soundBoss5HealLoop);
            
            xMove = true;
            step = 0;
            state = 111;
            
            if (global.gv08_debugMax)
            {
                tAtt = 90;
                step = 9;
            }
        }
    }
}
else if (state == 111)
{
    if (tAtt++ >= 90)
    {
        tAtt = 0;
        var nn = scrChoose(0, 1);
        
        if (instance_exists(node[nn]))
        {
            node[nn].image_speed = 1/3;
            node[nn].state = 1;
        }
        
        if (step++ >= 9)
        {
            step = 0;
            state++;
        }
    }
}
else if (state == 112)
{
    if (tAtt++ >= 150)
    {
        tAtt = 0;
        var _continue = false;
        
        with (o08_Mas)
        {
            if (state == GAMESTATE_BOSS_ACTIVE)
            {
                _continue = true;
                scr08_setDisplay(DISPLAY_ISABELL);
                state = GAMESTATE_ISABELL_INTRO;
            }
        }
        
        if (_continue)
        {
            var isa = instance_create(768, 16, o08_Isabell);
            isa.dad = id;
            state++;
        }
    }
}
else if (state == 120)
{
    if (tAtt++ >= 120)
    {
        tAtt = 0;
        var nn = scrChoose(0, 1);
        
        if (instance_exists(node[nn]))
        {
            node[nn].image_speed = 1/3;
            node[nn].state = 1;
        }
    }
}
else if (state == 150)
{
    yDrop += 0.01;
    y += yDrop;
    f = ++f % 8;
    
    if ((++tAtt % 12) == 0)
    {
        var _x = x + scrIRandomRange(-80, 80);
        var _y = y + scrIRandomRange(-80, 80);
        var fx = instance_create(_x, _y, o08_Explosion);
        
        with (fx)
        {
            sprite_index = sFX_ExplosionBig;
            image_speed = 1/3;
            z = other.z;
            scr08_perspective();
            depth--;
        }
    }
    
    if (y >= 800)
    {
        with (o08_Mas)
            scrSfx(soundBossSupernova, 80);
        
        tAtt = 0;
        depth = 1;
        
        with (o08_Wall)
            visible = false;
        
        state = 160;
        exit;
    }
}
else if (state == 160)
{
    depth = 1;
    
    if (instance_exists(o08_Ufo))
    {
        with (o08_Ufo)
        {
            x += scrIRandomRange(-4, 4);
            y += scrIRandomRange(-4, 4);
        }
    }
    
    if (tAtt++ >= 160)
    {
        with (o08_Mas)
        {
            t = 0;
            state = GAMESTATE_ENDING_1;
        }
        
        with (o08_mg_Mas)
            state = MGSTATE_INACTIVE;
        
        with (o08_Isabell)
            instance_destroy();
        
        with (o08_Ufo)
            state = 99;
        
        instance_destroy();
    }
    
    exit;
}

if (fireballActive && tFireball-- <= 0)
{
    tFireball = scrChoose(60, 90, 120);
    var yFireball = scrChoose(0, 32, 64, 96);
    
    while (yFireball == fireballPre)
        yFireball = scrChoose(0, 32, 64, 96);
    
    fireballPre = yFireball;
    
    if (scrIRandomRange(0, 1) == 0)
    {
        var bul = instance_create(-1000, 16 + yFireball, o08_enemy21);
    }
    else
    {
        var bul = instance_create(1000, 16 + yFireball, o08_enemy21);
        bul.image_xscale = -1;
        bul.direction = 180;
    }
}

if (iimg == 0)
{
    if (life <= 140)
    {
        iimg = 4;
        image_index += 4;
        
        if (image_index >= 8)
            image_index = 4;
    }
}

if (nonCollision || state == 120)
{
    if (image_index >= (2 + iimg))
        image_index = iimg;
}
else if (image_index >= (4 + iimg) || image_index < iimg)
{
    image_index = 2 + iimg;
}

scr08_perspective();
depth = 100;
