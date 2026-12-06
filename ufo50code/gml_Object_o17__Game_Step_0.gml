if (buttonDelay > 0)
    buttonDelay -= 1;

if ((currExtend == 0 && myScore >= 25000) || (currExtend == 1 && myScore >= 100000) || (currExtend == 2 && myScore >= 200000))
{
    scrSfx(sfx_special07, 79);
    pLives += 1;
    currExtend += 1;
}

if (state == -99)
{
    if (tBlink < 30)
        tBlink++;
    else
        tBlink = 0;
    
    if (substate == 0)
    {
        muteBGM();
        
        if (buttonDelay == 0)
        {
            scrGetInput(0);
            
            if (fire2pressed)
            {
                if (myScore > prevLoscore)
                {
                    scrHighscore(17, myScore, -1);
                    
                    with (o17__Enemy)
                    {
                        nullDeath = true;
                        instance_destroy();
                    }
                    
                    substate++;
                }
                else
                {
                    room_restart();
                }
                
                exit;
            }
        }
    }
    
    if (substate == 1)
    {
        if (!instance_exists(oHighscore))
        {
            room_restart();
            exit;
        }
    }
}
else if (state == -3)
{
    if (!bgmInit)
    {
        scrBGM(bgm17_intro);
        bgmInit = true;
    }
    
    if (!instance_exists(oDCut))
        scrExitToTitleScreen();
}
else if (state == -2)
{
    if (substate == -1)
    {
        if (t++ >= 30)
        {
            scrBGM(bgm17_characterSelect);
            t = 0;
            substate = 0;
        }
    }
    
    if (substate == 0)
    {
        scrGetInput(0);
        
        if (pressLeft)
        {
            scrSfx(sfx_navi08, 50);
            sel--;
            
            if (sel < 0)
                sel = 2;
        }
        else if (pressRight)
        {
            scrSfx(sfx_navi08, 50);
            sel++;
            
            if (sel > 2)
                sel = 0;
        }
        
        if (sel == 0)
        {
            pCharSel[0].sprite_index = s17_p2ship;
            pCharSel[1].sprite_index = s17_PlayerShipDe;
            pCharSel[2].sprite_index = s17_p3shipDe;
            pCharSelBG[0].sprite_index = s17_CharSelectBG;
            pCharSelBG[1].sprite_index = s17_CharSelectBGDe;
            pCharSelBG[2].sprite_index = s17_CharSelectBGDe;
        }
        else if (sel == 1)
        {
            pCharSel[0].sprite_index = s17_p2shipDe;
            pCharSel[1].sprite_index = s17_PlayerShip;
            pCharSel[2].sprite_index = s17_p3shipDe;
            pCharSelBG[0].sprite_index = s17_CharSelectBGDe;
            pCharSelBG[1].sprite_index = s17_CharSelectBG;
            pCharSelBG[2].sprite_index = s17_CharSelectBGDe;
        }
        else if (sel == 2)
        {
            pCharSel[0].sprite_index = s17_p2shipDe;
            pCharSel[1].sprite_index = s17_PlayerShipDe;
            pCharSel[2].sprite_index = s17_p3ship;
            pCharSelBG[0].sprite_index = s17_CharSelectBGDe;
            pCharSelBG[1].sprite_index = s17_CharSelectBGDe;
            pCharSelBG[2].sprite_index = s17_CharSelectBG;
        }
        
        if (fire2pressed)
        {
            scrSfx(sfx_select11, 55);
            
            for (var i = 0; i < 3; i++)
            {
                if (i != sel)
                {
                    with (pCharSel[i])
                        instance_destroy();
                }
            }
            
            t = 0;
            substate = 1;
            pCharSel[sel].state = 1;
            global.g17_pType = sel;
            var visor = instance_create(camera_get_view_x(view_get_camera(0)) + 16 + (128 * sel), camera_get_view_y(view_get_camera(0)) + 32, o17_CharSelectVisor);
            
            if (sel == 0)
                visor.sprite_index = s17_CharSelectVisor1;
            else if (sel == 1)
                visor.sprite_index = s17_CharSelectVisor2;
            else
                visor.sprite_index = s17_CharSelectVisor3;
            
            global.solutionState = false;
        }
        else if (sel == 2)
        {
            global.solutionState = true;
        }
        else
        {
            global.solutionState = false;
        }
    }
    else if (substate == 1)
    {
        t++;
        
        if (t == 90)
        {
            muteBGM();
            mute(sfx_launch01);
            
            with (o17_CharSelectVisor)
                instance_destroy();
        }
        else if (t >= 120)
        {
            scrSfx(sfx_explosion08, 81);
            t = 0;
            state = -1;
            set_xview(0);
            alarm[11] = 1;
            
            with (o17_pCharSel)
                instance_destroy();
            
            with (o17_bgCharSel)
                instance_destroy();
            
            if (global.cheatID != 1)
            {
                var obj = instance_create(192, 184, o17_BlinkText);
                obj.str = scrStringVal("first_extend", 25000);
            }
        }
    }
}
else if (state == -1)
{
    if (t++ >= 120)
    {
        t = 0;
        
        with (o17_bgCharSel)
            instance_destroy();
        
        wave = 1;
        wave = 1;
        state = 0;
        
        if (instance_exists(o17_BG))
        {
            o17_BG.wave = wave;
            o17_BG.transition = true;
        }
    }
}
else if (state == 0)
{
    var str = scrStringExt("wave_x", string(wave), 0, 4);
    var len = string_length(str);
    var tx = 192 - (len * 4);
    
    if (miscCount < 100)
    {
        if (dispWaveX < tx)
        {
            dispWaveX += 8;
        }
        else
        {
            dispWaveX = tx;
            miscCount++;
            
            if (miscCount == 100)
                scrBGM(myBGM[wave]);
        }
    }
    else if (dispWaveX < 384)
    {
        dispWaveX += 8;
    }
    else
    {
        miscCount = 0;
        dispWaveX = -128;
        state = 1;
    }
}
else if (state == 1)
{
    time += 1;
    var centerX = 192;
    
    if (nextSubWave)
    {
        if (wave == 1)
        {
            switch (subwave)
            {
                case 0:
                    var obj = instance_create(centerX - 120, -120, o17_Fly);
                    obj.stopY = 16;
                    obj = instance_create(centerX - 96, -32, o17_Fly);
                    obj.stopY = 64;
                    obj = instance_create(centerX - 64, -96, o17_Fly);
                    obj.stopY = 48;
                    obj = instance_create(centerX - 32, -64, o17_Fly);
                    obj.stopY = 16;
                    obj = instance_create(centerX + 32, -48, o17_Fly);
                    obj.stopY = 24;
                    obj = instance_create(centerX + 64, -64, o17_Fly);
                    obj.stopY = 48;
                    obj = instance_create(centerX + 96, -120, o17_Fly);
                    obj.stopY = 32;
                    obj = instance_create(centerX + 120, -32, o17_Fly);
                    obj.stopY = 64;
                    break;
                
                case 1:
                    var obj = instance_create(0, -32, o17_EnemyGen);
                    obj.direction = 0;
                    obj.speed = 3;
                    obj.numEnemies = 20;
                    obj.genTimerMax = 40;
                    break;
                
                case 2:
                    var obj = instance_create(0, -32, o17_EnemyGen);
                    obj.direction = 0;
                    obj.speed = 3;
                    obj.enemyType = 1;
                    obj.numEnemies = 8;
                    obj.genTimerMax = 300;
                    break;
                
                case 3:
                    var obj = instance_create(centerX - 96, -64, o17_Beetle);
                    obj.stopY = 16;
                    obj = instance_create(centerX + 96, -64, o17_Beetle);
                    obj.stopY = 16;
                    break;
            }
        }
        else if (wave == 2)
        {
            switch (subwave)
            {
                case 0:
                    var obj = instance_create(0, -32, o17_EnemyGen);
                    obj.direction = 0;
                    obj.speed = 3;
                    obj.enemyType = 2;
                    obj.numEnemies = 20;
                    obj.genTimerMax = 40;
                    break;
                
                case 1:
                    var obj = instance_create(0, -32, o17_EnemyGen);
                    obj.direction = 0;
                    obj.speed = 3;
                    obj.enemyType = 2;
                    obj.numEnemies = 30;
                    obj.genTimerMax = 40;
                    obj = instance_create(0, camera_get_view_y(view_get_camera(0)) + 216 + 32, o17_EnemyGen);
                    obj.direction = 0;
                    obj.speed = 3;
                    obj.enemyType = 3;
                    obj.numEnemies = 12;
                    obj.genTimerMax = 100;
                    break;
                
                case 2:
                    var obj = instance_create(centerX - 96, -64, o17_Locust);
                    obj.stopY = 16;
                    obj = instance_create(centerX + 96, -64, o17_Locust);
                    obj.stopY = 16;
                    obj = instance_create(0, -32, o17_EnemyGen);
                    obj.direction = 0;
                    obj.speed = 3;
                    obj.numEnemies = 20;
                    obj.genTimerMax = 40;
                    break;
                
                case 3:
                    var obj = instance_create(centerX, -64, o17_BigFly);
                    break;
            }
        }
        else if (wave == 3)
        {
            switch (subwave)
            {
                case 0:
                    var obj = instance_create(0, -32, o17_EnemyGen);
                    obj.direction = 0;
                    obj.speed = 3;
                    obj.enemyType = 7;
                    obj.numEnemies = 20;
                    obj.genTimerMax = 110;
                    obj.escalate = true;
                    obj = instance_create(0, -32, o17_bgGen);
                    obj.spawnType = 0;
                    obj.genTimerMax = 737;
                    obj = instance_create(0, -32, o17_bgGen);
                    obj.spawnType = 1;
                    obj.genTimerMax = 92;
                    obj = instance_create(0, -32, o17_bgGen);
                    obj.spawnType = 2;
                    obj.genTimerMax = 74;
                    break;
                
                case 1:
                    var obj = instance_create(0, -32, o17_EnemyGen);
                    obj.direction = 0;
                    obj.speed = 3;
                    obj.enemyType = 8;
                    obj.numEnemies = 4;
                    obj.genTimerMax = 300;
                    obj = instance_create(centerX - 96, -64, o17_Beetle);
                    obj.delayCount = 300;
                    obj.stopY = 16;
                    obj = instance_create(centerX + 96, -64, o17_Beetle);
                    obj.delayCount = 800;
                    obj.stopY = 16;
                    break;
                
                case 2:
                    var obj = instance_create(0, -32, o17_EnemyGen);
                    obj.direction = 0;
                    obj.speed = 3;
                    obj.enemyType = 7;
                    obj.numEnemies = 18;
                    obj.genTimerMax = 200;
                    obj = instance_create(0, -32, o17_EnemyGen);
                    obj.direction = 0;
                    obj.speed = 3;
                    obj.enemyType = 9;
                    obj.numEnemies = 4;
                    obj.genTimerMax = 900;
                    obj.escalate = true;
                    break;
                
                case 3:
                    var obj = instance_create(centerX, -64, o17_Crab);
                    break;
            }
        }
        else if (wave == 4)
        {
            switch (subwave)
            {
                case 0:
                    var obj = instance_create(0, -32, o17_EnemyGen);
                    obj.direction = 0;
                    obj.speed = 3;
                    obj.enemyType = 10;
                    obj.numEnemies = 10;
                    obj.genTimerMax = 200;
                    obj = instance_create(0, -32, o17_EnemyGen);
                    obj.direction = 0;
                    obj.speed = 3;
                    obj.numEnemies = 20;
                    obj.genTimerMax = 80;
                    break;
                
                case 1:
                    var obj = instance_create(48, camera_get_view_y(view_get_camera(0)) + 216 + 32, o17_EnemyGen);
                    obj.enemyType = 12;
                    obj.numEnemies = 20;
                    obj.genTimerMax = 40;
                    obj.delayCount = 200;
                    obj = instance_create((camera_get_view_x(view_get_camera(0)) + 384) - 48, camera_get_view_y(view_get_camera(0)) + 216 + 32, o17_EnemyGen);
                    obj.enemyType = 12;
                    obj.numEnemies = 20;
                    obj.genTimerMax = 40;
                    obj.delayCount = 600;
                    obj = instance_create(48, camera_get_view_y(view_get_camera(0)) + 216 + 32, o17_EnemyGen);
                    obj.enemyType = 12;
                    obj.numEnemies = 20;
                    obj.genTimerMax = 40;
                    obj.delayCount = 1000;
                    break;
                
                case 2:
                    var obj = instance_create(0, -32, o17_EnemyGen);
                    obj.direction = 0;
                    obj.speed = 3;
                    obj.enemyType = 11;
                    obj.numEnemies = 15;
                    obj.genTimerMax = 140;
                    obj.delayCount = 200;
                    obj = instance_create(centerX - 96, -64, o17_Moth);
                    obj.stopY = 32;
                    obj.delayCount = 600;
                    break;
                
                case 3:
                    var obj = instance_create(centerX - 96, -64, o17_Moth);
                    obj.stopY = 32;
                    obj.encounter = 1;
                    obj.delayCount = 600;
                    obj = instance_create(centerX + 96, -64, o17_Mantis);
                    obj.stopY = 64;
                    obj.delayCount = 400;
                    break;
            }
        }
        else if (wave == 5)
        {
            switch (subwave)
            {
                case 0:
                    break;
                
                case 1:
                    break;
                
                case 2:
                    break;
                
                case 3:
                    var obj = instance_create(centerX, -64, o17_Flower);
                    obj.stopY = 80;
                    obj.delayCount = 400;
                    break;
            }
        }
        
        nextSubWave = false;
    }
    else
    {
        switch (subwave)
        {
            case 0:
            case 1:
            case 2:
                if (!instance_exists(oEnemy))
                {
                    subwave++;
                    nextSubWave = true;
                }
                
                break;
            
            case 3:
                if (!instance_exists(oEnemy))
                {
                    miscCount = 0;
                    miscCount2 = 0;
                    state = 2;
                }
                
                break;
        }
    }
}
else if (state == 2)
{
    var str = scrStringEven("wave_complete", 4);
    var len = string_length(str);
    var tx = 192 - (4 * len);
    
    if (miscCount < 100)
    {
        if (dispWaveX < tx)
        {
            dispWaveX += 8;
        }
        else
        {
            dispWaveX = tx;
            miscCount++;
            
            if (miscCount == 100)
            {
                secs = floor(time / 60);
                msecs = time - (secs * 60);
                msecs = floor(msecs * 100) / 100;
                bonus = 0;
                
                if (wave == 1)
                    bonus = (6000 - time) * 10;
                else if (wave == 2)
                    bonus = (9600 - time) * 10;
                else if (wave == 3)
                    bonus = (9600 - time) * 10;
                else if (wave == 4)
                    bonus = (9600 - time) * 10;
                else if (wave == 5)
                    bonus = (6000 - time) * 10;
                
                bonus += (5000 * pLives);
            }
        }
    }
    else if (miscCount == 100)
    {
        if (miscCount2 < 280)
        {
            miscCount2++;
            
            if (miscCount2 == 20 || miscCount2 == 100 || miscCount2 == 180)
                scrSfx(sfx_special04d, 80);
        }
        else
        {
            muteBGM();
            scrSfx(sfx_transition04, 81);
            miscCount = 101;
        }
    }
    else if (dispWaveX < 384)
    {
        dispWaveX += 8;
    }
    else if (wave == 5)
    {
        state = 3;
        cutCount = 90;
        
        if (instance_exists(o17_BG))
            o17_BG.scrollSpeedAim = 0;
        
        with (o17_Player)
            speed = 0;
        
        if (myScore >= CHERRY_GOAL)
            scrWin(global.CHERRY_WIN);
        else
            scrWin(global.GOLD_WIN);
        
        scrSaveGame(0);
    }
    else
    {
        muteBGM();
        wave++;
        subwave = 0;
        nextSubWave = true;
        time = 0;
        
        if (instance_exists(o17_BG))
        {
            o17_BG.wave = wave;
            o17_BG.transition = true;
        }
        
        miscCount = 0;
        dispWaveX = -128;
        state = 0;
    }
}
else if (state == 1000)
{
    if (!bgmInit)
    {
        scrBGM(bgm17_intro);
        bgmInit = true;
    }
    
    if (!instance_exists(oTextBox))
    {
        alarm[11] = -1;
        scrDrawTextBoxOpenedExSplit(0, 144, 0, 64, -1000, scrString("ending_1"), 42, 3);
        oTextBox.drawBorder = false;
        state += 1;
    }
}
else if (state == 1001)
{
    if (!instance_exists(oTextBox))
    {
        scrDrawTextBoxOpenedExSplit(0, 144, 0, 64, -1000, scrString("ending_2"), 42, 3);
        oTextBox.drawBorder = false;
        state += 1;
    }
}
else if (state == 1002)
{
    if (!instance_exists(oTextBox))
    {
        scrDrawTextBoxOpenedExSplit(0, 144, 0, 64, -1000, scrString("ending_3"), 42, 3);
        oTextBox.drawBorder = false;
        state += 1;
    }
}
else if (state == 1003)
{
    if (!instance_exists(oTextBox))
    {
        state += 1;
        miscCount = 0;
    }
}
else if (state == 1004)
{
    if (miscCount++ >= 32)
    {
        scrGetInput(0);
        
        if (fire2pressed)
        {
            muteBGM();
            scrHighscore(17, myScore, -1);
            scrExitToTitleScreen();
        }
    }
}
