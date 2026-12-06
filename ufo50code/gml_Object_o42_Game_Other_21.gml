if (subState == 0)
{
    scrBGM(bgm42_characterSelect);
    subState = 1;
    team[0][0] = -1;
    team[0][1] = -1;
    team[0][2] = -1;
    team[1][0] = -1;
    team[1][1] = -1;
    team[1][2] = -1;
    teamIndex[0] = 0;
    teamIndex[1] = 0;
    draftIndex[0] = 0;
    draftIndex[1] = 6;
    
    if (numPlayers == 2)
        whoseTurn = scrChoose(0, 1);
    else
        whoseTurn = 0;
    
    turnCount = 1;
    aiOdds = 4;
    draftList = ds_list_create();
    ds_list_clear(draftList);
    
    for (var i = 0; i <= 7; i++)
    {
        ds_list_add(draftList, i);
        ds_list_add(draftList, i + 10);
    }
    
    scrShuffle(draftList);
    
    for (var i = 0; i <= 6; i++)
    {
        draftPool[i][0] = ds_list_find_value(draftList, i);
        draftPool[i][1] = true;
    }
    
    ds_list_destroy(draftList);
    draftList = -1;
    scrTransition(14, 32, 0, -20, true);
}

if (subState == 1)
{
    if (scrTransitionDone())
        subState = 2;
}

if (subState == 2)
{
    if (numPlayers == 1 && bFire2pressed[1])
    {
        scrSfx(soundP2JumpIn, 51);
        numPlayers = 2;
        global.numPlayers = 2;
        scrInputClearBoth();
    }
    
    if (numPlayers == 1 && whoseTurn == 1)
    {
        scrInputClearBoth();
        
        if ((timer % 16) == 0)
        {
            if (rand(1, floor(aiOdds)) == 1)
                bFire2pressed[1] = true;
            else
                bPressRight[1] = true;
            
            aiOdds -= 0.2;
        }
    }
    
    var draftPos = draftIndex[whoseTurn];
    
    if (bPressLeft[whoseTurn])
    {
        scrSfx(soundCharselNavi, 10);
        draftPos--;
        
        if (draftPos < 0)
            draftPos = 6;
        
        while (!draftPool[draftPos][1])
        {
            draftPos--;
            
            if (draftPos < 0)
                draftPos = 6;
        }
    }
    else if (bPressRight[whoseTurn])
    {
        scrSfx(soundCharselNavi, 10);
        draftPos++;
        
        if (draftPos > 6)
            draftPos = 0;
        
        while (!draftPool[draftPos][1])
        {
            draftPos++;
            
            if (draftPos > 6)
                draftPos = 0;
        }
    }
    else
    {
        while (!draftPool[draftPos][1])
        {
            draftPos++;
            
            if (draftPos > 6)
                draftPos = 0;
        }
    }
    
    if (bFire2pressed[whoseTurn])
    {
        scrSfx(soundCharselSelect, 15);
        team[whoseTurn][teamIndex[whoseTurn]] = draftPool[draftPos][0];
        teamIndex[whoseTurn]++;
        draftPool[draftPos][1] = false;
        turnCount++;
        
        if (turnCount == 2 || turnCount == 4 || turnCount == 6)
            whoseTurn = !whoseTurn;
        
        if (numPlayers == 1 && whoseTurn == 0)
        {
            draftPos = scrIRandomRange(0, 6);
            aiOdds = 4;
        }
        
        while (!draftPool[draftPos][1])
        {
            draftPos++;
            
            if (draftPos > 6)
                draftPos = 0;
        }
        
        if (turnCount == 7)
            subState = 3;
    }
    
    draftIndex[whoseTurn] = draftPos;
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        if (objective == OBJECTIVE_RING)
        {
            subState = 4;
            stateTimer = 0;
            scrMessageSet(scrString("draft_instruction_2"));
        }
        else
        {
            muteBGM();
            futureState = STATE_KO_DRAFT_INTRO;
        }
    }
}

if (subState == 4)
{
    stateTimer++;
    
    if (textMessagePos < textMessageLength && (stateTimer % 8) == 0)
        scrSfx(soundText, 20);
    
    if (stateTimer >= 224)
    {
        muteBGM();
        futureState = STATE_RING_DRAFT_INTRO;
        rrIndex = scrIRandomRange(0, 8);
        rrWins[0] = 0;
        rrWins[1] = 0;
    }
}
