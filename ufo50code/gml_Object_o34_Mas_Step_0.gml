var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));
var _scrollFrame = false;

if (global.halfTime == 0)
    _scrollFrame = true;

if (state >= 60 && state < 70)
    global.solutionState = true;
else
    global.solutionState = false;

if ((++tWater % 40) == 0)
{
    sWater += 4;
    sWater %= 16;
    var pWater = iWater;
    
    if (iWater == 0)
    {
        if (_xv > 3648)
            iWater++;
    }
    else if (iWater == 1)
    {
        if (_xv > 7488)
            iWater++;
    }
    else if (iWater == 2)
    {
        if (_xv > 11328)
            iWater++;
    }
    
    if (pWater != iWater)
    {
        if (verify(o34_Water))
            o34_Water.iWater = iWater;
    }
}

if (state == 10)
{
    state = 20;
    instance_create(x, y, o34_Extender);
    scrBGM(bgm34_gameplay);
    points[0] = 0;
    points[1] = 0;
    p[0] = instance_create(x + 16, y, o34_Player);
    p[0].num = 0;
    p[0].face = 1;
    p[0].spriteRun = s34_NinjaRun;
    p[0].spriteJump = s34_NinjaJump2;
    p[0].myWpn = o34_Shuriken;
    life[0] = 3;
    pointsPre[0] = 0;
    
    if (multip)
    {
        p[1] = instance_create((x + 8) - 24, y, o34_Player);
        p[1].num = 1;
        p[1].face = 1;
        p[1].spriteRun = s34_P2Run;
        p[1].spriteJump = s34_P2Jump2;
        p[1].myWpn = o34_Shuriken2;
        p[1].sprite_index = s34_P2Run;
        life[0] = 2;
        life[1] = 2;
        pointsPre[1] = 0;
    }
    
    pointsBalloon = 0;
    reqBalloon = 3000;
    bItemReset = false;
    bItemCount = 0;
    bItemType = 0;
    scroll = true;
    tLightning = 0;
    _xv = max(0, round(p[0].x - 192));
    set_xview(_xv);
    
    with (o34_eSpawn)
    {
        if (x < (_xv + 384 + 16))
        {
            if (global.g34_loop > 0)
            {
                if (spawn == o34_eFish)
                    spawn = o34_eFishB;
                else if (spawn == o34_eSnake)
                    spawn = o34_eRagSpawner;
                else if (spawn == o34_eShroom)
                    spawn = o34_eNoil;
            }
            
            instance_create(x, y, spawn);
            instance_destroy();
        }
    }
    
    if (global.g34_loop > 0 || global.cheatID == 1)
    {
        if (global.g34_loop == 0)
            global.g34_loop = 1;
        
        points[0] = max(0, global.g34_score[0]);
        
        if (multip)
        {
            life[0] = max(global.g34_life[0], 2);
            life[1] = max(global.g34_life[1], 2);
            points[1] = max(0, global.g34_score[1]);
        }
        else
        {
            life[0] = max(global.g34_life[0], 3);
        }
    }
}
else if (state == 20)
{
    if (_scrollFrame)
    {
        var _tileOffset = _xv % 16;
        
        if (_tileOffset == 0)
        {
            var _xColumn = _xv + 384 + 16;
            var _columnTrigger = collision_line(_xColumn + 8, 0, _xColumn + 8, 216, o34_BonusSmall, false, true);
            
            if (instance_exists(_columnTrigger))
            {
                for (var i = 0; i < 12; i++)
                {
                    with (instance_position(_xColumn + 8, (i * 16) + 8, o34_BonusSmall))
                        visible = true;
                }
            }
            
            _xColumn = _xv - 16;
            _columnTrigger = collision_line(_xColumn + 8, 0, _xColumn + 8, 216, o34_BonusSmall, false, true);
            
            if (instance_exists(_columnTrigger))
            {
                for (var i = 0; i < 12; i++)
                {
                    with (instance_position(_xColumn + 8, (i * 16) + 8, o34_BonusSmall))
                        instance_destroy();
                }
            }
        }
        else if (_tileOffset == 1)
        {
            var _xColumn = _xv + 384 + 16;
            var _columnTrigger = collision_line(_xColumn + 8, 0, _xColumn + 8, 216, o34_eSpawn, false, true);
            
            if (instance_exists(_columnTrigger))
            {
                for (var i = 0; i < 14; i++)
                {
                    with (instance_position(_xColumn + 8, (i * 16) + 8, o34_eSpawn))
                    {
                        if (global.g34_loop > 0)
                        {
                            if (spawn == o34_eFish)
                                spawn = o34_eFishB;
                            else if (spawn == o34_eSnake)
                                spawn = o34_eRagSpawner;
                            else if (spawn == o34_eShroom)
                                spawn = o34_eNoil;
                        }
                        
                        instance_create(x, y, spawn);
                        instance_destroy();
                    }
                }
            }
        }
    }
    
    if (pointsPre[0] < points[0])
    {
        pointsBalloon += (points[0] - pointsPre[0]);
        pointsPre[0] = points[0];
        
        if (pointsBalloon >= reqBalloon)
        {
            scrSfx(sfx_special_loop00, 89, true, false);
            pointsBalloon -= reqBalloon;
            instance_create(_xv + 192, _yv + 216 + 32, o34_Balloon);
            
            if (reqBalloon == 3000)
                reqBalloon = 4000;
            else if (reqBalloon == 4000)
                reqBalloon = 5000;
        }
    }
    
    if (multip)
    {
        if (pointsPre[1] < points[1])
        {
            pointsBalloon += (points[1] - pointsPre[1]);
            pointsPre[1] = points[1];
            
            if (pointsBalloon >= reqBalloon)
            {
                scrSfx(sfx_special_loop00, 89, true, false);
                pointsBalloon -= reqBalloon;
                instance_create(_xv + 192, _yv + 216 + 32, o34_Balloon);
                
                if (reqBalloon == 3000)
                    reqBalloon = 4000;
                else if (reqBalloon == 4000)
                    reqBalloon = 5000;
            }
        }
    }
    
    if (!bItemReset && _xv > 7680)
    {
        bItemReset = true;
        bItemCount = 0;
        bItemType = 0;
        
        with (o34_BonusSmall)
        {
            worth = 5;
            sprite_index = s34_BonusSmallA;
        }
    }
    
    tLightning = ++tLightning % 150;
    
    if (tLightning == 0)
    {
        var _lightning = collision_rectangle(_xv, -512, _xv + 384, -496, o34_LightnV, 0, 0);
        
        if (verify(_lightning))
        {
            scrSfx(sfx_elec01, 40, false, false);
            
            with (o34_LightnV)
            {
                y = yy;
                image_index = 0;
                state = 1;
            }
        }
    }
    
    if ((++tText % 60) == 0)
        mText = ++mText % 2;
}
else if (state == 50)
{
    if (t++ >= 240)
    {
        if (global.attractMode)
        {
            scrExitToTitleScreen();
            exit;
        }
        
        scrSaveGame(0);
        scrHighscore(34, points[0], points[1]);
        scrExitToTitleScreen();
    }
}
else if (state == 60)
{
    t++;
    
    if (t == 30)
        scrBGM(bgm34_intro, false);
    
    if (t >= 90)
    {
        t = 0;
        state++;
    }
}
else if (state == 61)
{
    blinkIntro++;
    
    if (yIntro > -32)
    {
        yIntro -= 2;
    }
    else
    {
        scrSfx(sfx_warn00, 10);
        state++;
    }
}
else if (state == 62)
{
    blinkIntro++;
    
    if (t++ >= 30)
    {
        t = 0;
        state++;
    }
}
else if (state == 63)
{
    blinkIntro++;
    xIntro += 3;
    
    if (t++ >= 45)
    {
        t = 0;
        p[0] = instance_create(xcs + 64, ycs + 16, o34_Player);
        
        with (p[0])
        {
            num = 0;
            face = 1;
            spriteRun = s34_NinjaRun;
            spriteJump = s34_NinjaJump2;
            human = false;
            scrInputClear();
            holdRight = true;
        }
        
        if (multip)
        {
            p[1] = instance_create(xcs + 16, ycs + 16, o34_Player);
            
            with (p[1])
            {
                num = 1;
                face = 1;
                spriteRun = s34_P2Run;
                spriteJump = s34_P2Jump2;
                sprite_index = s34_P2Run;
                human = false;
                scrInputClear();
                holdRight = true;
            }
        }
        
        state++;
    }
}
else if (state == 64)
{
    var nmult;
    
    if (multip)
        nmult = 2;
    else
        nmult = 1;
    
    for (var i = 0; i < nmult; i++)
    {
        with (p[i])
        {
            fire2pressed = false;
            
            if (global.halfTime)
                x++;
            
            if (x < -80)
            {
                if (state == 0 && x > -200)
                    fire2pressed = true;
                
                if (state == 1 && x > -144)
                    fire2pressed = true;
            }
            
            if (x >= 0)
                instance_destroy();
        }
    }
    
    xIntro += 3;
    
    if (t++ >= 240)
    {
        t = 0;
        depth = 0;
        
        with (o34_Player)
            instance_destroy();
        
        state = 70;
    }
}

if (state >= 60 && state < 70)
{
    var introSkip = false;
    scrGetInput(0);
    
    if (fire2pressed)
        introSkip = true;
    
    if (multip)
    {
        scrGetInput(1);
        
        if (fire2pressed)
            introSkip = true;
    }
    
    if (introSkip)
    {
        muteBGM();
        t = 0;
        depth = 0;
        
        with (o34_Player)
            instance_destroy();
        
        state = 70;
    }
}

if (state == 70)
{
    if (t++ >= 75)
    {
        t = 0;
        _xv = 0;
        set_xview(_xv);
        state = 10;
    }
}
else if (state == 80)
{
    if (t++ >= 210)
    {
        t = 0;
        yScrollSpeed = 0;
        yViewDelta = 0;
        
        if (global.g34_loop == 0)
            scrWin(global.GOLD_WIN);
        else
            scrWin(global.CHERRY_WIN);
        
        scrSaveGame(0);
        state = 81;
    }
}
else if (state == 81)
{
    if (yScrollSpeed > -4)
        yScrollSpeed -= 0.005;
    
    yViewDelta += yScrollSpeed;
    
    while (yViewDelta <= -1)
    {
        yViewDelta++;
        _yv--;
    }
    
    var _stop = -448;
    _yv = max(_yv, _stop);
    set_yview(_yv);
    
    if (_yv == _stop)
    {
        with (o34_Player)
            instance_destroy();
        
        state = 82;
    }
}
else if (state == 82)
{
    imgEnd += 0.2;
    imgEnd %= 2;
    
    if (global.halfTime)
        xEnd -= 1;
    else
        xEnd -= 2;
    
    if (xEnd <= 16)
    {
        scrBGM(bgm34_stingWin, false);
        state = 83;
    }
}
else if (state == 83)
{
    if (t++ >= 240)
    {
        t = 0;
        _xv = scrQuantize(_xv, 8);
        set_xview(_xv);
        state = 84;
    }
}
else if (state == 84)
{
    t = ++t % 40;
    
    if (t == 0 && global.g34_loop > 0)
    {
        var sxw = _xv + (scrChoose(0, 1, 2, 3, 4, 5, 18, 19, 20, 21, 22, 23) * 16);
        var sw = instance_create(sxw, _yv - 8, o34_Bonus);
        sw.direction = 270;
        sw.speed = 2;
        
        with (o34_Bonus)
        {
            if (y >= (_yv + 200))
                instance_destroy();
        }
    }
    
    scrGetInput(0);
    
    if (fire2pressed)
    {
        if (global.g34_loop == 0)
        {
            global.g34_loop++;
            global.g34_life[0] = life[0];
            global.g34_score[0] = points[0];
            
            if (multip)
            {
                global.g34_life[1] = life[1];
                global.g34_score[1] = points[1];
            }
            
            room_restart();
        }
        else
        {
            state = 50;
        }
    }
}

with (o34__ePar)
{
    if ((x + xCenter) > _xv && (x + xCenter) < (_xv + 384))
        drawSprite = true;
    else
        drawSprite = false;
    
    if (x < (_xv - 128))
        instance_destroy();
}
