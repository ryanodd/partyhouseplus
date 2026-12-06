if (subState == 0)
{
    subState = 1;
    tStinger = 0;
    var hatch = false;
    
    with (o20_Enemy)
    {
        if (level == ENEMY_EGG_HATCHED)
            hatch = true;
    }
    
    if (points[cp] >= POINT_GOAL && instance_number(o20_Hunter) > 0)
    {
        endCondition = 1;
        
        if (job == CHERRY_GOAL && !practiceMode)
            scrMessageSet(scrStringExt("hunter_of_the_year", 0, 24, 0));
        else if (job == GOLD_GOAL && !practiceMode)
            scrMessageSet(scrStringExt("hunter_of_the_week", 0, 24, 0));
        else
            scrMessageSet(scrStringExt("won_game", 0, 24, 0));
        
        msgInputs = false;
        
        with (o20_Enemy)
            isFlickering = true;
        
        newKillTimer = 0;
    }
    else if (instance_number(o20_Hunter) == 0)
    {
        endCondition = 2;
        scrBGM(bgm20_stingDeath, false);
        
        if (job <= 1 || practiceMode)
            scrMessageSet(scrStringExt("lost_game_died", 0, 24, 0));
        else
            scrMessageSet(scrStringExt("streak_ended", 0, 24, 0));
        
        msgInputs = false;
    }
    else if (hatch)
    {
        endCondition = 3;
        scrBGM(bgm20_stingDeath, false);
        
        if (job <= 1 || practiceMode)
            scrMessageSet(scrStringExt("lost_game_hatch", 0, 24, 0));
        else
            scrMessageSet(scrStringExt("streak_ended", 0, 24, 0));
        
        msgInputs = false;
    }
    else
    {
        endCondition = 4;
        scrBGM(bgm20_stingDeath, false);
        
        if (job <= 1 || practiceMode)
            scrMessageSet(scrStringExt("lost_game_time", 0, 24, 0));
        else
            scrMessageSet(scrStringExt("streak_ended", 0, 24, 0));
        
        msgInputs = false;
    }
}

if (subState == 1)
{
    if (endCondition != 1)
    {
        if (tStinger++ >= 300)
        {
            if (!practiceMode)
            {
                var try_again = scrStringExt("try_again", 0, 10, 0);
                var i = string_length(try_again) + 1;
                
                while (i <= 10)
                {
                    try_again += " ";
                    i++;
                }
                
                var quit = scrStringExt("quit", 0, 11, 0);
                i = string_length(quit) + 1;
                
                while (i <= 11)
                {
                    quit += " ";
                    i++;
                }
                
                scrMessageSet(" " + try_again + "  " + quit);
                msgInputs = false;
                textMessagePos = textMessageLength;
                continueX = 0;
                scrSfx(soundNaviC, 20);
                subState = 5;
            }
            else if (fire2pressed)
            {
                scrExitToTitleScreen();
                exit;
            }
        }
        
        exit;
    }
    else if (fire2pressed && textMessagePos >= textMessageLength)
    {
        fire2pressed = false;
        subState = 2;
    }
}

if (subState == 2)
{
    scrMessageSet("");
    msgInputs = false;
    
    with (o20_Enemy)
        hp = 0;
    
    if (instance_number(o20_Enemy) == 0)
    {
        scrBGM(bgm20_stingWin, false);
        subState = 3;
        newKillTimer = 0;
    }
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer == 64)
    {
        with (o20_Hunter)
        {
            if (controller == 0)
                sprite_index = s20_HunterCelebrating;
            else if (controller == 1)
                sprite_index = s20_HunterCelebrating2;
            
            image_speed = 0.1;
        }
        
        aiming[0] = false;
        aiming[1] = false;
        
        if (!practiceMode)
        {
            if (job == GOLD_GOAL)
                scrWin(global.GOLD_WIN);
            
            if (job == CHERRY_GOAL)
                scrWin(global.CHERRY_WIN);
            
            if (job == 1)
                scrWin(global.GARDEN_WIN);
        }
    }
    
    if (stateTimer >= 270)
    {
        if (!practiceMode)
        {
            var next_job = scrStringExt("next_job", 0, 10, 0);
            var i = string_length(next_job) + 1;
            
            while (i <= 10)
            {
                next_job += " ";
                i++;
            }
            
            var quit;
            
            if (global.cheatID <= 0)
                quit = scrStringExt("save_and_quit", 0, 11, 0);
            else
                quit = scrStringExt("quit", 0, 11, 0);
            
            i = string_length(quit) + 1;
            
            while (i <= 11)
            {
                quit += " ";
                i++;
            }
            
            scrMessageSet(" " + next_job + "  " + quit);
            msgInputs = false;
            textMessagePos = textMessageLength;
            continueX = 0;
            scrSfx(soundNaviC, 20);
            subState = 4;
        }
        else if (fire2pressed)
        {
            scrExitToTitleScreen();
            exit;
        }
    }
}

if (subState == 4)
{
    stateTimer++;
    
    if (pressLeft || pressRight)
    {
        scrSfx(soundNaviC, 20);
        continueX = !continueX;
    }
    
    if (fire2pressed)
    {
        msgInputs = false;
        
        if (continueX == 0)
        {
            midJob = true;
            skipStreakMenu = true;
            scrSaveGame(0);
            scrMessageSet("");
            futureState = STATE_LEVEL_GEN;
        }
        else if (continueX == 1)
        {
            midJob = false;
            scrSaveGame(0);
            scrMessageSet("");
            scrExitToTitleScreen();
        }
    }
}

if (subState == 5)
{
    stateTimer++;
    
    if (pressLeft || pressRight)
    {
        scrSfx(soundNaviC, 20);
        continueX = !continueX;
    }
    
    if (fire2pressed)
    {
        msgInputs = false;
        scrSfx(soundSelectC, 30);
        job = 0;
        prevEnemyPowers[PURPLE] = 0;
        prevEnemyPowers[ORANGE] = 0;
        prevEnemyPowers[BLUE] = 0;
        prevLevel2Card[0] = "";
        prevLevel2Card[1] = "";
        prevLevel2Card[2] = "";
        midJob = false;
        scrSaveGame(0);
        
        if (continueX == 0)
        {
            scrMessageSet("");
            futureState = STATE_LEVEL_GEN;
        }
        else if (continueX == 1)
        {
            scrMessageSet("");
            scrExitToTitleScreen();
        }
    }
}
