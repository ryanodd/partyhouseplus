if (subState == 0)
{
    subState++;
    actionHighlight = NUM_ACTIONS_PER_GOD + 1;
    godAvail[god] = 0;
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer >= 24)
    {
        stateTimer = 0;
        subState = 1.5;
        hudShiftX = 0;
    }
}

if (subState == 1.5)
{
    if (seventhFlagTimer > 0)
        seventhFlagTimer--;
    
    if (seventhFlagTimer == 0)
    {
        stateTimer = 0;
        subState = 1.6;
        scrSfx(sfx_special12, 100);
        
        if (NUM_CONTROL_POINTS > 0)
            scrMessageSet(scrString("seventh_flag"));
        else
            scrMessageSet(scrString("seventh_castle"));
    }
    else if (seventhFlagTimer == SEVENTH_FLAG_NOTIFY)
    {
        stateTimer = 0;
        subState = 1.7;
        scrSfx(sfx_warn02, 100);
        
        if (NUM_CONTROL_POINTS > 0)
        {
            var str = scrString("custom_seventh_flag");
            str = string_copy(str, 1, string_length(str) - 1);
            scrMessageSet(str + " " + scrStringVal("setting_seventh_flag_2", seventhFlagTimer) + "!");
        }
        else
        {
            var loc = map[seventhFlagX][seventhFlagY];
            
            with (loc)
                terrain = 12;
            
            var str = scrString("custom_seventh_castle");
            str = string_copy(str, 1, string_length(str) - 1);
            scrMessageSet(str + " " + scrStringVal("setting_seventh_flag_2", seventhFlagTimer) + "!");
        }
        
        scrMessageInsertBreaks(280);
    }
    else
    {
        subState = 2;
    }
}

if (subState == 1.6)
{
    stateTimer++;
    
    if (stateTimer >= 300)
    {
        stateTimer = 0;
        var loc = map[seventhFlagX][seventhFlagY];
        
        if (verify(loc))
        {
            if (NUM_CONTROL_POINTS == 0)
                loc.terrain = loc.owner;
            else
                loc.terrain *= -1;
        }
        
        seventhFlagTimer = -1;
        seventhFlagX = -1;
        seventhFlagY = -1;
        subState = 2;
    }
}

if (subState == 1.7)
{
    stateTimer++;
    
    if (stateTimer >= 300)
    {
        stateTimer = 0;
        subState = 2;
    }
}

if (subState == 2)
{
    var victoryCheck = 0;
    var numCastles = 0;
    
    if (player == 1)
        opp = 2;
    else
        opp = 1;
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            if (map[i][j].owner == player && map[i][j].terrain <= 2)
                numCastles++;
        }
    }
    
    if (numCastles >= CASTLES_TO_WIN)
    {
        victoryCheck = true;
        flagCounter[player]++;
        
        if (flagCounter[player] > TURNS_TO_HOLD_CASTLES)
            flagCounter[player] = TURNS_TO_HOLD_CASTLES;
        
        flagCounter[opp] = 0;
    }
    else
    {
        flagCounter[player] = 0;
    }
    
    if (victoryCheck)
    {
        scrSfx(soundFlagGained, 80);
        
        if (numPlayers == 1 && player == 1)
        {
            if (NUM_CONTROL_POINTS == 0 || flagCounter[player] >= 2)
                scrMessageSet(scrStringExt("hold_castle_you_" + string(flagCounter[player]), CASTLES_TO_WIN, 35, 0));
            else
                scrMessageSet(scrStringExt("hold_castle_you_1_alt", CASTLES_TO_WIN, 35, 0));
        }
        
        if (numPlayers == 1 && player == 2)
        {
            if (NUM_CONTROL_POINTS == 0 || flagCounter[player] >= 2)
                scrMessageSet(scrStringExt("hold_castle_enemy_" + string(flagCounter[player]), CASTLES_TO_WIN, 35, 0));
            else
                scrMessageSet(scrStringExt("hold_castle_enemy_1_alt", CASTLES_TO_WIN, 35, 0));
        }
        
        if (numPlayers == 2)
            scrMessageSet(scrStringExt("hold_castle_p_" + string(flagCounter[player]), player, 35, 0));
        
        subState++;
    }
    else
    {
        scrSfx(soundPlayerTransition, 80);
        subState = 4;
    }
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer >= 240)
    {
        scrSfx(soundPlayerTransition, 80);
        stateTimer = 0;
        subState++;
    }
}

if (subState == 4)
{
    stateTimer++;
    
    if ((stateTimer % 2) == 0)
        hudShiftX -= 8;
    
    if (abs(hudShiftX) >= HUD_WIDTH)
    {
        stateTimer = 0;
        
        if (player == 1 && numPlayers == 2)
        {
            player = 2;
            controller = 2;
            
            if (aiVersus)
                controller = 3;
        }
        else if (player == 1 && numPlayers == 1)
        {
            player = 2;
            controller = 3;
        }
        else
        {
            player = 1;
            controller = 1;
            
            if (aiVersus)
                controller = 3;
        }
        
        if (numPlayers == 1)
            futureState = STATE_START_TURN;
        else if (!fogOfWar)
            futureState = STATE_START_TURN;
        else
            futureState = STATE_FOG_WARNING;
    }
}
