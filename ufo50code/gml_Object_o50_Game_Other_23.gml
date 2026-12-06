if (subState == 0)
{
    subState = 1;
    titleY = 0;
    
    if (prevState != STATE_END_BATTLE)
    {
        matchType = 0;
        aiDifficulty = 0;
        hotseat = false;
        fogOfWar = true;
        firstPlayer = 0;
        secondPlayerBonus = 15;
        ancestors = 0;
        mapBalance = 2;
        NUM_CONTROL_POINTS = 2;
        seventhFlagTimer = SEVENTH_FLAG_CUSTOM[6];
        seventhFlagIndex = 6;
    }
}

if (subState == 1)
{
    if (aiVersus)
    {
        titleY = 9;
        fire2pressed = true;
    }
    
    if (pressUp)
    {
        scrSfx(soundNavi, 50);
        titleY--;
        
        if (titleY < 0)
            titleY = 10;
        
        scr50_HoldFlicker();
    }
    else if (pressDown)
    {
        scrSfx(soundNavi, 50);
        titleY++;
        
        if (titleY > 10)
            titleY = 0;
        
        scr50_HoldFlicker();
    }
    
    if (titleY == 0)
    {
        if (fire2pressed || pressRight)
        {
            scrSfx(soundBattleSelect, 60);
            matchType++;
            
            if (matchType > 1)
                matchType = 0;
        }
        else if (fire1pressed || pressLeft)
        {
            scrSfx(soundBattleSelect, 60);
            matchType--;
            
            if (matchType < 0)
                matchType = 1;
        }
    }
    else if (titleY == 1)
    {
        if (fire2pressed || pressRight)
        {
            scrSfx(soundBattleSelect, 60);
            aiDifficulty++;
            
            if (aiDifficulty > 7)
                aiDifficulty = 0;
        }
        else if (fire1pressed || pressLeft)
        {
            scrSfx(soundBattleSelect, 60);
            aiDifficulty--;
            
            if (aiDifficulty < 0)
                aiDifficulty = 7;
        }
    }
    else if (titleY == 2)
    {
        if (fire2pressed || pressRight || fire1pressed || pressLeft)
        {
            scrSfx(soundBattleSelect, 60);
            fogOfWar = !fogOfWar;
        }
    }
    else if (titleY == 4)
    {
        if (fire2pressed || pressRight)
        {
            scrSfx(soundBattleSelect, 60);
            firstPlayer++;
            
            if (firstPlayer > 2)
                firstPlayer = 0;
        }
        else if (fire1pressed || pressLeft)
        {
            scrSfx(soundBattleSelect, 60);
            firstPlayer--;
            
            if (firstPlayer < 0)
                firstPlayer = 2;
        }
    }
    else if (titleY == 5)
    {
        if (fire2pressed || pressRight)
        {
            scrSfx(soundBattleSelect, 60);
            secondPlayerBonus++;
            
            if (secondPlayerBonus > 50)
                secondPlayerBonus = 0;
        }
        else if (fire1pressed || pressLeft)
        {
            scrSfx(soundBattleSelect, 60);
            secondPlayerBonus--;
            
            if (secondPlayerBonus < 0)
                secondPlayerBonus = 50;
        }
    }
    else if (titleY == 3)
    {
        if (fire2pressed || pressRight || fire1pressed || pressLeft)
        {
            scrSfx(soundBattleSelect, 60);
            ancestors = !ancestors;
        }
    }
    else if (titleY == 6)
    {
        if (fire2pressed || pressRight)
        {
            scrSfx(soundBattleSelect, 60);
            mapBalance++;
            
            if (mapBalance > 5)
                mapBalance = 0;
        }
        else if (fire1pressed || pressLeft)
        {
            scrSfx(soundBattleSelect, 60);
            mapBalance--;
            
            if (mapBalance < 0)
                mapBalance = 5;
        }
    }
    else if (titleY == 7)
    {
        if (fire2pressed || pressRight)
        {
            scrSfx(soundBattleSelect, 60);
            NUM_MOUNTAINS++;
            
            if (NUM_MOUNTAINS > 9)
                NUM_MOUNTAINS = 0;
        }
        else if (fire1pressed || pressLeft)
        {
            scrSfx(soundBattleSelect, 60);
            NUM_MOUNTAINS--;
            
            if (NUM_MOUNTAINS < 0)
                NUM_MOUNTAINS = 9;
        }
    }
    else if (titleY == 8)
    {
        if (fire2pressed || pressRight)
        {
            scrSfx(soundBattleSelect, 60);
            NUM_CONTROL_POINTS++;
            
            if (NUM_CONTROL_POINTS > 5)
                NUM_CONTROL_POINTS = 0;
        }
        else if (fire1pressed || pressLeft)
        {
            scrSfx(soundBattleSelect, 60);
            NUM_CONTROL_POINTS--;
            
            if (NUM_CONTROL_POINTS < 0)
                NUM_CONTROL_POINTS = 5;
        }
    }
    else if (titleY == 9)
    {
        if (fire2pressed || pressRight)
        {
            scrSfx(soundBattleSelect, 60);
            seventhFlagIndex = scrPlusWrap(seventhFlagIndex, array_length(SEVENTH_FLAG_CUSTOM) - 1);
        }
        else if (fire1pressed || pressLeft)
        {
            scrSfx(soundBattleSelect, 60);
            seventhFlagIndex--;
            
            if (seventhFlagIndex < 0)
                seventhFlagIndex = array_length(SEVENTH_FLAG_CUSTOM) - 1;
        }
    }
    else if (titleY == 10)
    {
        if (fire2pressed)
        {
            scrSfx(soundBattleSelect, 60);
            subState = 2;
        }
    }
}

if (subState == 2)
{
    if (stateTimer++ >= 30)
    {
        numPlayers = matchType + 1;
        SECOND_PLAYER_EXTRA_SEEDS = secondPlayerBonus;
        SCRAMBLED_ACTIONS = ancestors;
        seventhFlagTimer = SEVENTH_FLAG_CUSTOM[seventhFlagIndex];
        
        if (NUM_CONTROL_POINTS == 5)
            NUM_CONTROL_POINTS = scrIRandomRange(0, 4);
        
        futureState = STATE_LEVEL_GEN;
    }
}
