if (setup == 50)
{
    scrGetInput(0);
    
    if (naviSel[0] == 0)
    {
        if (pressLeft)
        {
            scrSfx(sfx_navi00, 40);
            var np = navi[0];
            
            while (navi[0] == np || navi[0] == navi[1])
            {
                navi[0]--;
                
                if (navi[0] < 0)
                    navi[0] = 5;
            }
        }
        else if (pressRight)
        {
            scrSfx(sfx_navi00, 40);
            var np = navi[0];
            
            while (navi[0] == np || navi[0] == navi[1])
            {
                navi[0]++;
                
                if (navi[0] > 5)
                    navi[0] = 0;
            }
        }
        else if (fire2pressed)
        {
            if (naviSel[0] == 0)
            {
                mute(sfx_deselect00);
                scrSfx(sfx_select01, 45);
                naviSel[0] = 1;
            }
        }
    }
    else if (fire1pressed)
    {
        if (naviSel[0] == 1)
        {
            mute(sfx_select01);
            scrSfx(sfx_deselect00, 45);
            naviSel[0] = 0;
            t = 0;
        }
    }
    
    scrGetInput(1);
    
    if (global.numPlayers == 1)
    {
        if (fire2pressed)
        {
            fire2pressed = false;
            global.numPlayers = 2;
            multip = true;
            navi[1] = 1;
            scrSfx(sfx_special05, 51);
        }
    }
    
    if (multip)
    {
        if (naviSel[1] == 0)
        {
            if (pressLeft)
            {
                scrSfx(sfx_navi00, 40);
                var np = navi[1];
                
                while (navi[1] == np || navi[1] == navi[0])
                {
                    navi[1]--;
                    
                    if (navi[1] < 0)
                        navi[1] = 5;
                }
            }
            else if (pressRight)
            {
                scrSfx(sfx_navi00, 40);
                var np = navi[1];
                
                while (navi[1] == np || navi[1] == navi[0])
                {
                    navi[1]++;
                    
                    if (navi[1] > 5)
                        navi[1] = 0;
                }
            }
            else if (fire2pressed)
            {
                if (naviSel[1] == 0)
                {
                    mute(sfx_deselect00);
                    scrSfx(sfx_select01, 45);
                    naviSel[1] = 1;
                }
            }
        }
        else if (fire1pressed)
        {
            if (naviSel[1] == 1)
            {
                mute(sfx_select01);
                scrSfx(sfx_deselect00, 45);
                naviSel[1] = 0;
                t = 0;
            }
        }
    }
    
    if (naviSel[0] == 1)
    {
        if (!multip || naviSel[1] == 1)
        {
            if (t++ >= 45)
            {
                t = 0;
                playerSel[0] = navi[0];
                playerSel[1] = navi[1];
                ds_grid_set(dsScore, 0, 5, playerSel[0]);
                
                if (multip)
                {
                    ds_grid_set(dsScore, 0, 4, playerSel[1]);
                    nShuf = 3;
                }
                else
                {
                    while (ds_grid_get(dsScore, 0, 4) == ds_grid_get(dsScore, 0, 5))
                        ds_grid_set(dsScore, 0, 4, scrIRandomRange(0, 5));
                }
                
                while (ds_grid_get(dsScore, 0, 3) == ds_grid_get(dsScore, 0, 5) || ds_grid_get(dsScore, 0, 3) == ds_grid_get(dsScore, 0, 4))
                    ds_grid_set(dsScore, 0, 3, scrIRandomRange(0, 5));
                
                while (ds_grid_get(dsScore, 0, 2) == ds_grid_get(dsScore, 0, 5) || ds_grid_get(dsScore, 0, 2) == ds_grid_get(dsScore, 0, 4) || ds_grid_get(dsScore, 0, 2) == ds_grid_get(dsScore, 0, 3))
                    ds_grid_set(dsScore, 0, 2, scrIRandomRange(0, 5));
                
                while (ds_grid_get(dsScore, 0, 1) == ds_grid_get(dsScore, 0, 5) || ds_grid_get(dsScore, 0, 1) == ds_grid_get(dsScore, 0, 4) || ds_grid_get(dsScore, 0, 1) == ds_grid_get(dsScore, 0, 3) || ds_grid_get(dsScore, 0, 1) == ds_grid_get(dsScore, 0, 2))
                    ds_grid_set(dsScore, 0, 1, scrIRandomRange(0, 5));
                
                while (ds_grid_get(dsScore, 0, 0) == ds_grid_get(dsScore, 0, 5) || ds_grid_get(dsScore, 0, 0) == ds_grid_get(dsScore, 0, 4) || ds_grid_get(dsScore, 0, 0) == ds_grid_get(dsScore, 0, 3) || ds_grid_get(dsScore, 0, 0) == ds_grid_get(dsScore, 0, 2) || ds_grid_get(dsScore, 0, 0) == ds_grid_get(dsScore, 0, 1))
                    ds_grid_set(dsScore, 0, 0, scrIRandomRange(0, 5));
                
                for (var i = 0; i < 6; i++)
                    iUfoCuts[i] = ds_grid_get(dsScore, 0, 5 - i);
                
                set_yview(0);
                nview = camera_get_view_x(view_get_camera(0));
                nextSetup = 60;
                setup = 30;
            }
        }
    }
}
else if (setup == 60)
{
    var skip = false;
    
    if (t++ >= 30)
    {
        t = 0;
        
        if (!bgmTrig)
        {
            scrBGM(bgm28_stingIntro, false);
            bgmTrig = true;
        }
        
        for (var i = 0; i < 96; i++)
            iCrowd[i] = scrChoose(0, 1);
        
        if (xUfoCuts > 800)
            skip = true;
    }
    
    xUfoCuts++;
    sinUfoCuts = scrWrap(sinUfoCuts - 3, 360);
    scrGetInput(0);
    
    if (fire2pressed)
        skip = true;
    
    if (skip)
    {
        muteBGM();
        t = 0;
        scrInputClear();
        nextSetup = 0;
        setup = 30;
    }
}
else if (setup == 0)
{
    tBGM = 0;
    trigEndPhaseBGM = false;
    var xv = camera_get_view_x(view_get_camera(0));
    var yv = camera_get_view_y(view_get_camera(0));
    var checknum = instance_number(o28_CheckpointH);
    
    for (var i = 0; i < checknum; i++)
        ccollision[i] = instance_find(o28_CheckpointH, i);
    
    for (var i = 0; i < checknum; i++)
    {
        if (collision_rectangle(xv, yv, xv + 384, yv + 216, ccollision[i], 0, 0))
        {
            checkp[ccollision[i].num] = ccollision[i];
            
            if (ccollision[i].num == 0)
                ccollision[i].visible = true;
        }
    }
    
    checknum = instance_number(o28_PowerupSpawn);
    var psCount = -1;
    
    for (var i = 0; i < checknum; i++)
        ccollision[i] = instance_find(o28_PowerupSpawn, i);
    
    for (var i = 0; i < checknum; i++)
    {
        if (collision_rectangle(xv, yv, xv + 384, yv + 216, ccollision[i], 0, 0))
        {
            psCount++;
            powerupSpawn[psCount] = ccollision[i];
        }
    }
    
    tPSpawn = 0;
    
    with (o28_TurbopadL)
    {
        if (scrOnScreenEx(0))
        {
            active = true;
            visible = true;
        }
        else
        {
            active = false;
        }
    }
    
    setup = 4;
    
    if (global.attractMode)
        setup = 5;
}
else if (setup == 4)
{
    if (t++ >= 30)
    {
        t = 0;
        
        if (countdown > 0)
        {
            countdown--;
            
            if (countdown < 3)
                scrSfx(sfx_polyCountdown00, 40);
        }
        else
        {
            countdown = 4;
            tLaunch = 8;
            setup = 5;
        }
    }
}
else if (setup == 5)
{
    if (tLaunch++ == 8)
    {
        tLaunch = 0;
        
        if (rCount < 5)
        {
            rCount++;
            scrSfx(sfx_launch00, 81);
            var uId = ds_grid_get(dsScore, 0, 5 - rCount);
            racer[rCount] = instance_create(spawn[currStage].x + 8, spawn[currStage].y + 8, o28_Egg);
            racer[rCount].image_index = uId;
            racer[rCount].sUfo = sUfo[uId];
            racer[rCount].myId = uId;
            racer[rCount].sNum = rCount;
            racer[rCount].dad = id;
            racer[rCount].firstSpawn = true;
            racer[rCount].lap = 0;
            racer[rCount].lapPos = 0;
            racer[rCount].inGoal = false;
            
            if (uId == playerSel[0])
            {
                racer[rCount].human = true;
                racer[rCount].num = 0;
                lapP1TimeStamp = current_time;
                raceP1TimeStamp = current_time;
            }
            else if (multip && uId == playerSel[1])
            {
                racer[rCount].human = true;
                racer[rCount].num = 1;
                lapP2TimeStamp = current_time;
                raceP2TimeStamp = current_time;
            }
            else
            {
                racer[rCount].human = false;
                racer[rCount].num = 99;
            }
            
            ds_grid_set(dsRank, 0, rCount, racer[rCount]);
            ds_grid_set(dsRank, 1, rCount, rCount);
            scrFX(s28_Launch, 0.5, spawn[currStage].x, spawn[currStage].y);
        }
        else
        {
            setup = 100;
        }
    }
}
else if (setup == 15)
{
    scrGetInput(0);
    
    if (t++ >= 60 || fire2pressed)
    {
        t = 0;
        var sdc = instance_create(camera_get_view_x(view_get_camera(0)) + 160, camera_get_view_y(view_get_camera(0)) + 80, o28_SDChar);
        sdc.img = ds_grid_get(dsRank, 0, 0).myId * 2;
        sdc.image_index = sdc.img;
        setup++;
    }
}
else if (setup == 16)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        with (o28_SDChar)
            instance_destroy();
        
        setup++;
        var _firstPlace = ds_grid_get(dsRank, 0, 0);
        
        if (_firstPlace.num == 0 || _firstPlace.num == 1)
        {
            scrWin(global.GARDEN_WIN);
            scrSaveGame(0);
        }
    }
}
else if (setup == 17)
{
    if (t++ >= 20)
    {
        t = 0;
        
        for (var i = 0; i < 6; i++)
            ds_grid_set(dsScore, 2, i, pointPos[racer[5 - i].lapPos * 0.000001]);
        
        if (currStage == 0)
            ds_grid_sort(dsScore, 2, 0);
        
        ds_grid_copy(dsScorePrev, dsScore);
        setup++;
    }
}
else if (setup == 18)
{
    scrGetInput(0);
    
    if (t < 90)
        t++;
    
    if (t > 45 && (t % 4) == 0)
    {
        scrSfx(sfx_collect03, 85);
        
        for (var i = 0; i < 6; i++)
        {
            for (var j = 0; j < 6; j++)
            {
                if (racer[i].myId == j)
                    rNum = j;
            }
            
            var rNum = ds_grid_value_y(dsScore, 0, 0, 0, 5, rNum);
            
            if (ds_grid_get(dsScore, 2, rNum) > 0)
            {
                ds_grid_add(dsScore, 2, rNum, -1);
                ds_grid_add(dsScore, 1, rNum, 1);
            }
        }
    }
    
    if (fire2pressed)
    {
        t = 0;
        
        while (ds_grid_get_max(dsScore, 2, 0, 2, 5) > 0)
        {
            var rNum = -1;
            
            for (var i = 0; i < 6; i++)
            {
                for (var j = 0; j < 6; j++)
                {
                    if (racer[i].myId == j)
                        rNum = j;
                }
                
                rNum = ds_grid_value_y(dsScore, 0, 0, 0, 5, rNum);
                
                if (ds_grid_get(dsScore, 2, rNum) > 0)
                {
                    ds_grid_add(dsScore, 2, rNum, -1);
                    ds_grid_add(dsScore, 1, rNum, 1);
                }
            }
        }
        
        ds_grid_sort(dsScore, 1, 0);
        var sdc = instance_create(camera_get_view_x(view_get_camera(0)) + 160, camera_get_view_y(view_get_camera(0)) + 80, o28_SDChar);
        sdc.img = ds_grid_get(dsScore, 0, 0) * 2;
        sdc.image_index = sdc.img;
        setup++;
    }
}
else if (setup == 19)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        muteBGM();
        
        with (o28_CheckpointH)
            visible = false;
        
        with (o28_TurbopadL)
            visible = false;
        
        with (o28_TurboPadR)
            visible = false;
        
        with (o28_Powerup)
            instance_destroy();
        
        with (o28_Bomb)
            instance_destroy();
        
        with (o28_Mace)
            instance_destroy();
        
        with (o28_MegaBomb)
            instance_destroy();
        
        with (o28_Bullet01)
            instance_destroy();
        
        with (o28_UFO)
            instance_destroy();
        
        with (o28_Egg)
            instance_destroy();
        
        with (oUFOThruster)
            instance_destroy();
        
        with (o28_SDChar)
            instance_destroy();
        
        if (currStage < 7)
        {
            scrSfx(sfx_transition01, 89);
            rCount = -1;
            uCount = 0;
            currStage++;
            nview = currStage * 384;
            setup = 20;
        }
        else if (ds_grid_get(dsScore, 0, 0) == playerSel[0] || (multip && ds_grid_get(dsScore, 0, 0) == playerSel[1]))
        {
            winnerChar = ds_grid_get(dsScore, 0, 0);
            winState = 0;
            
            if (ds_grid_get(dsScore, 1, 0) == 72)
                winState = 1;
            
            nextSetup = 90;
            setup = 30;
        }
        else
        {
            scrExitToTitleScreen();
        }
    }
}
else if (setup == 20)
{
    if (camera_get_view_x(view_get_camera(0)) < nview)
    {
        set_xview(camera_get_view_x(view_get_camera(0)) + 4);
    }
    else
    {
        with (o28_UFO)
            instance_destroy();
        
        with (o28_Egg)
            instance_destroy();
        
        with (o28_Powerup)
            instance_destroy();
        
        set_xview(nview);
        setup = 0;
    }
}
else if (setup == 30)
{
    if (t++ >= 30)
    {
        t = 0;
        
        if (nextSetup == 90)
        {
            scrBGM(bgm28_stingWin, false);
            
            if (winState == 0)
                scrWin(global.GOLD_WIN);
            else
                scrWin(global.CHERRY_WIN);
            
            scrSaveGame(0);
        }
        
        setup = nextSetup;
    }
}
else if (setup == 90)
{
    for (var i = 0; i < 2; i++)
    {
        scrGetInput(i);
        
        if (fire2pressed)
        {
            muteBGM();
            setup = 95;
            break;
        }
    }
}
else if (setup == 95)
{
    set_view(384, 224);
    setup += 1;
    miscCount = 120;
}
else if (setup == 96)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            style = 3;
            fontType = 1;
            fontHeight = 16;
            scrollLines = 20;
            textLingerTime = 240;
            
            for (var n = 0; n < scrollLines; n++)
                strScroll[n] = scrStringManual("game_credits_28_" + string(n + 1), 0);
        }
        
        setup += 1;
        miscCount = 120;
    }
}
else if (setup == 97)
{
    if (!instance_exists(oDCut))
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            instance_create(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108, o28_TheEnd);
            setup += 1;
            miscCount = 60;
        }
    }
}
else if (setup == 98)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        for (var i = 0; i < 2; i++)
        {
            scrGetInput(i);
            
            if (fire2pressed)
            {
                scrExitToTitleScreen();
                break;
            }
        }
    }
}

if (setup < 100)
    exit;

if (tBGM != -1)
{
    if (tBGM++ >= 8)
    {
        scrBGM(bgm28_gameplay);
        tBGM = -1;
    }
}

if (tRank++ == 10)
{
    tRank = 0;
    scr28_RankUpdate();
}

if (instance_number(o28_Powerup) == 0)
{
    var SPAWN_TIME = 300;
    
    if (global.cheatID == 1)
        SPAWN_TIME = 1;
    
    if (tPSpawn++ >= SPAWN_TIME)
    {
        tPSpawn = scrChoose(-90, -30, 0, 30, 90);
        var spawnpoint = powerupSpawn[scrIRandomRange(0, 3)];
        
        with (instance_create(spawnpoint.x, spawnpoint.y, o28_Powerup))
        {
            type = scrIRandomRange(0, 4);
            sprite_index = s[type];
        }
    }
}

if (goalPos == 6)
{
    p1InGoal = false;
    p2InGoal = false;
    goalPos = 0;
    setup = 15;
    
    if (global.attractMode)
        scrExitToTitleScreen();
}
else if ((!multip && p1InGoal) || (multip && p1InGoal && p2InGoal))
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        p1InGoal = false;
        p2InGoal = false;
        ds_grid_sort(dsRank, 1, 0);
        
        for (var i = 0; i < 6; i++)
        {
            var rUfo = ds_grid_get(dsRank, 0, i);
            rUfo.lapPos = (5 - i) * 1000000;
            ds_grid_set(dsRank, 1, i, rUfo.lapPos);
        }
        
        with (o28_UFO)
            inGoal = true;
        
        with (o28_Egg)
            inGoal = true;
        
        var sdc = instance_create(camera_get_view_x(view_get_camera(0)) + 160, camera_get_view_y(view_get_camera(0)) + 80, o28_SDChar);
        sdc.img = ds_grid_get(dsRank, 0, 0).myId * 2;
        sdc.image_index = sdc.img;
        goalPos = 0;
        setup = 16;
    }
}
