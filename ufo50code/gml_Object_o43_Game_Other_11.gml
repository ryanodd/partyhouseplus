if (subState == 0)
{
    subState = 1;
    scrBGM(bgm43_characterSelect);
    game = 1;
    blowouts = 0;
    scr43_ClearGame();
    athlete[1] = false;
    athlete[2] = false;
    athlete[3] = false;
    athlete[4] = false;
    lastboss = false;
    
    for (var i = 1; i <= 14; i++)
        chars[i][PLAYED] = false;
    
    draftOptions[1] = scrIRandomRange(1, 12);
    
    for (var a = 2; a <= 5; a++)
    {
        var redundant;
        
        do
        {
            draftOptions[a] = scrIRandomRange(1, 12);
            redundant = false;
            var i = a - 1;
            
            while (i >= 1)
            {
                if (draftOptions[i] == draftOptions[a])
                    redundant = true;
                
                i--;
            }
        }
        until (!redundant);
    }
    
    for (var i = 1; i <= 5; i++)
    {
        var draftable = instance_create((i * 32) + 96, 110, o43_Draftable);
        
        if (verify(draftable))
        {
            draftable.sprite_index = chars[draftOptions[i]][SPRITE];
            draftable.image_speed = 0;
            draftable.image_index = 0;
            draftable.charID = draftOptions[i];
            draftIDs[i] = draftable.id;
            
            if ((i % 2) == 0)
                draftable.image_xscale = -1;
        }
    }
    
    draftTeam = scrChoose(1, 2);
    
    if (numPlayers == 1 || playMode == COOP)
        draftTeam = 1;
    
    draftTurn = 0;
    draftX = 1;
    
    with (o43_Coach)
        visible = false;
    
    with (o43_Bumper)
        visible = false;
    
    with (o43_Bumper2)
        visible = false;
    
    metaTrigger = 0;
}

if (subState == 1)
{
    draftTurn++;
    
    if (draftTurn == 5)
    {
        subState = 4;
        exit;
    }
    
    while (!draftOptions[draftX])
    {
        draftX++;
        
        if (draftX > 5)
            draftX = 1;
    }
    
    scrInputClear();
    
    if (draftTurn == 2)
        draftTeam = !(draftTeam - 1) + 1;
    
    if (draftTurn == 4)
        draftTeam = !(draftTeam - 1) + 1;
    
    if (draftTeam == 1 && playMode != DEMO)
    {
        if (draftTurn >= 3 && playMode == COOP)
        {
            draftPlayer = 2;
            inputPlayer = 2;
        }
        else
        {
            draftPlayer = 1;
            inputPlayer = 1;
        }
    }
    else if (draftTeam == 2 && numPlayers == 2 && playMode == VS)
    {
        draftPlayer = 2;
        inputPlayer = 2;
    }
    else
    {
        draftPlayer = 3;
        inputPlayer = 0;
    }
    
    subState = 2;
}

if (subState == 2)
{
    if (draftPlayer == 3)
    {
        aiTimer += scrIRandomRange(1, 3);
        stateTimer++;
        scrInputClear();
        
        if ((aiTimer % 19) == 0)
            pressRight = true;
        
        if ((aiTimer % 37) == 0 && stateTimer >= 64)
        {
            fire2pressed = true;
            stateTimer = 0;
        }
    }
    
    if (draftPlayer == 2 && holdDown)
        metaTrigger++;
    else
        metaTrigger = 0;
    
    if (pressRight)
    {
        scrSfx(soundNaviB, 50);
        
        do
        {
            draftX++;
            
            if (draftX > 5)
                draftX = 1;
        }
        until (draftOptions[draftX]);
    }
    
    if (pressLeft)
    {
        scrSfx(soundNaviB, 50);
        
        do
        {
            draftX--;
            
            if (draftX < 0)
                draftX = 5;
        }
        until (draftOptions[draftX]);
    }
    
    with (o43_Draftable)
    {
        if (id == other.draftIDs[other.draftX])
            selected = true;
        else
            selected = false;
    }
    
    if (fire2pressed)
    {
        scrSfx(soundSelectB, 60);
        var pick;
        
        if (draftTurn <= 2)
            pick = 1;
        else
            pick = 2;
        
        if (draftTeam == 1)
            athlete[pick] = draftOptions[draftX];
        
        if (draftTeam == 2)
            athlete[pick + 2] = draftOptions[draftX];
        
        with (draftIDs[draftX])
        {
            if (other.draftTeam == 1)
            {
                x = 16 + (32 * pick);
                image_xscale = 1;
            }
            
            if (other.draftTeam == 2)
            {
                x = 272 + (32 * pick);
                image_xscale = -1;
            }
            
            y = 172;
            flickerTimer = 48;
        }
        
        draftOptions[draftX] = false;
        
        with (o43_Draftable)
            selected = false;
        
        subState = 3;
    }
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        stateTimer = 0;
        subState = 1;
    }
}

if (subState == 4)
{
    stateTimer++;
    
    if (stateTimer >= 24)
    {
        for (var i = 1; i <= 5; i++)
        {
            if (draftOptions[i])
            {
                with (draftIDs[i])
                    crying = true;
                
                lastboss = draftOptions[i];
            }
        }
        
        stateTimer = 0;
        subState = 5;
    }
}

if (subState == 5)
{
    if (stateTimer == 0)
        scrSfx(soundCry, 61);
    
    stateTimer++;
    
    if (stateTimer >= 100)
    {
        muteBGM();
        stateTimer = 0;
        subState = 6;
        scrTransition(15, 32, 0, -20, false);
    }
}

if (subState == 6)
{
    if (scrTransitionDone())
    {
        if (!shownTutorial)
            futureState = STATE_TUTORIAL;
        else
            futureState = STATE_MATCH_SETUP;
    }
}
