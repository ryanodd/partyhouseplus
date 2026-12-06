with (o04__Land)
    depth = 500;

with (o04_Water)
    depth = 490;

with (o04_Sightlines)
    depth = 480;

with (o04_LandFlash)
    depth = 480;

with (o04_TriggerStone)
    depth = 475;

with (o04_Home)
    depth = 470;

with (o04_Fruit)
    depth = 400 - y;

with (o04_Boulder)
    depth = 400 - y;

with (o04__Prey)
{
    depth = 398 - y;
    
    if (instance_place(x, y, o04_Log))
        depth = 450;
    
    if (instance_place(x, y, o04_LogV))
        depth = 450;
}

with (o04_Log)
    depth = 397 - y;

with (o04_LogV)
    depth = 396 - y;

with (o04_Steps)
    depth = 500;

with (o04_Enemy)
    depth = 395 - y;

with (o04_Bird)
    depth = 10;

depth = 0;

if (state == STATE_ENDING)
{
    if (substate == 0)
    {
        substate++;
        mute(soundEnding);
        scrBGM(bgm04_dialogue);
        
        with (o04_Enemy)
            instance_destroy();
        
        levelPercent[lvl] = 100;
        var cherryPercent = 0;
        
        for (var i = 1; i <= NUM_LEVELS; i++)
            cherryPercent += levelPercent[i];
        
        cherryPercent = round((cherryPercent / (100 * NUM_LEVELS)) * 100);
        
        if (levelPercent[NUM_LEVELS] > 0)
            scrWin(global.GOLD_WIN);
        
        if (cherryPercent == 100)
            scrWin(global.CHERRY_WIN);
        
        if (cherryPercent >= GARDEN_GOAL)
            scrWin(global.GARDEN_WIN);
        
        scrSaveGame(0);
        var getStr = scrStringSplit("ending_1", 42, 3);
        var str1 = getStr[0];
        var str2 = getStr[1];
        var str3 = getStr[2];
        scrDrawTextBoxEx(0, 136, 384, 64, -1000, str1, str2, str3);
    }
    
    if (substate == 1)
    {
        if (!ver(oTextBox))
        {
            substate++;
            var getStr = scrStringSplit("ending_2", 42, 3);
            var str1 = getStr[0];
            var str2 = getStr[1];
            var str3 = getStr[2];
            scrDrawTextBoxOpenedEx(0, 136, 384, 64, -1000, str1, str2, str3);
        }
    }
    
    if (substate == 2)
    {
        if (!ver(oTextBox))
        {
            substate++;
            var getStr = scrStringSplit("ending_3", 42, 3);
            var str1 = getStr[0];
            var str2 = getStr[1];
            var str3 = getStr[2];
            scrDrawTextBoxOpenedEx(0, 136, 384, 64, -1000, str1, str2, str3);
        }
    }
    
    if (substate == 3)
    {
        if (!ver(oTextBox))
        {
            substate++;
            var getStr = scrStringSplit("ending_4", 42, 3);
            var str1 = getStr[0];
            var str2 = getStr[1];
            var str3 = getStr[2];
            scrDrawTextBoxOpenedEx(0, 136, 384, 64, -1000, str1, str2, str3);
        }
    }
    
    if (substate == 4)
    {
        if (!ver(oTextBox))
        {
            muteBGM();
            scrSfxLoop(soundRainbowA, 80);
            substate = 8;
        }
    }
    
    if (substate == 8)
    {
        with (o04_Liz)
        {
            visible = false;
            instance_create(x, y, o04_LizEnding);
        }
        
        stateTimer++;
        
        if (stateTimer >= 200)
        {
            stateTimer = 0;
            substate++;
        }
    }
    
    if (substate == 9)
    {
        if (stateTimer == 0)
        {
            mute(soundRainbowA);
            scrSfx(soundRainbowB, 85);
            stateTimer = 1;
        }
        
        with (o04_LizEnding)
        {
            sprite_index = s04_LizEnding2;
            speed += 0.05;
            direction = 90;
            
            if (y < -500)
            {
                other.substate = 10;
                instance_destroy();
            }
        }
    }
    
    if (substate == 10)
        scr04_ChangeState(STATE_CREDITS);
}
