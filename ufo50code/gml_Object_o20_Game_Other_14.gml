if (subState == 0)
{
    var onlyMovement = true;
    
    for (var i = 0; i < 7; i++)
    {
        if (deck[cp][i].category != CARD_MOVEMENT)
            onlyMovement = false;
    }
    
    if (onlyMovement)
        deck[cp][7].active = true;
    
    if (numPlayers == 2)
    {
        var hunterExists = false;
        
        with (o20_Hunter)
        {
            if (controller == other.cp)
                hunterExists = true;
        }
        
        if (!hunterExists)
        {
            futureState = STATE_PLAYER_HANDOFF;
            exit;
        }
    }
    
    subState = 1;
    
    if (numPlayers == 1)
    {
        if (triggeredMetaMessage)
        {
            scrMessageSet(scrStringManual("game_meta_message_20", 0));
            triggeredMetaMessage = false;
            msgInputs = false;
        }
        else if (justStartedLevel)
        {
            if (job < 10)
                scrMessageSet(scrStringExt("start_job_" + string(job), 0, 24, 0));
            else
                scrMessageSet(scrStringExt("start_job_10", 0, 24, 0));
            
            msgInputs = false;
            justStartedLevel = false;
            selectorBlink = 48;
            
            with (o20_CardSelector)
                flickerTimer = 0;
        }
        else if (turns == TURN_MAX && !gaveTimeWarning)
        {
            scrMessageSet(scrStringExt("time_warning", 0, 24, 0));
            msgInputs = false;
            gaveTimeWarning = true;
        }
    }
    else if (numPlayers == 2)
    {
        if (justStartedLevel || justMadeHandoff)
        {
            scrMessageSet(scrStringExt("player_turn", cp + 1, 0, 0));
            msgInputs = false;
            
            if (justStartedLevel)
            {
                with (o20_Hunter)
                {
                    if (controller == other.cp)
                        isFlickering = true;
                }
            }
            
            justStartedLevel = false;
            justMadeHandoff = false;
        }
        else if (treasure[cp] >= 2 && treasure[cp] > lastTurnTreasure[cp] && !upgradeNotice2P)
        {
            upgradeNotice2P = true;
            
            if (!taughtHowToUpgrade)
            {
                scrMessageSet(scrStringExt("new_modules_1", "{D}", 24, 0));
                msgInputs = true;
                taughtHowToUpgrade = true;
                hasUpgraded = true;
            }
            else
            {
                scrMessageSet(scrStringExt("new_modules_2", 0, 24, 0));
                msgInputs = false;
            }
        }
    }
    
    useNumber = 1;
    bSelectorX = playerX[cp];
    bSelectorY = playerY[cp];
    prevSelectionX = playerX[cp];
    prevSelectionY = playerY[cp];
}

if (subState == 1)
{
    if (pressLeft || pressRight || pressDown || fire1pressed || fire2pressed)
    {
        with (o20_Hunter)
            isFlickering = false;
    }
    
    if (numPlayers == 2 && holdUp)
        exit;
    
    if (pressLeft || pressRight)
    {
        mute(soundDeselect);
        mute(soundInactive);
        scrSfx(soundNaviA, 20);
    }
    
    if (pressLeft)
        selectorX[cp]--;
    
    if (pressRight)
        selectorX[cp]++;
    
    if (selectorX[cp] < 0)
        selectorX[cp] = 7;
    
    if (selectorX[cp] > 7)
        selectorX[cp] = 0;
    
    if (fire1pressed)
    {
        mute(soundDeselect);
        mute(soundInactive);
        scrSfx(soundNaviA, 20);
        selectorX[cp] = 7;
    }
    
    if (fire2pressed && verify(deck[cp][selectorX[cp]]) && textMessagePos >= textMessageLength)
    {
        if (deck[cp][selectorX[cp]].active)
        {
            mute(soundDeselect);
            
            if (selectorX[cp] < 7)
                scrSfx(soundSelectA, 40);
            else
                scrSfx(soundRest, 40);
            
            futureState = STATE_CARD_USE;
            exit;
        }
        else
        {
            scrSfx(soundInactive, 60);
        }
    }
    
    if (pressDown && selectorX[cp] != 7 && !holdLeft && !holdRight && !pressLeft && !pressRight)
    {
        if (hasUpgraded || treasure[cp] >= 2)
        {
            mute(soundDeselect);
            mute(soundInactive);
            scrSfx(soundSelectB, 40);
            futureState = STATE_BUY_SELECT;
            exit;
        }
        else
        {
            scrSfx(soundInactive, 60);
        }
    }
}
