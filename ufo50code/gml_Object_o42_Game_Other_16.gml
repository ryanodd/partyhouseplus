with (o42__Player)
    disableAI = true;

if (objective == OBJECTIVE_RING || mode == MODE_DRAFT)
{
    with (o42__Player)
        disableInteraction = true;
}

with (o42_LandMine)
    armed = true;

screenShake = false;

if (subState == 0)
{
    muteBGM();
    subState = 1;
    slowMotion = true;
    
    if (matchTimer <= 0 && objective == OBJECTIVE_KO)
        scr42_Message(scrString("time_up"), 32, 0, global.fontGradient, 16777215);
}

if (subState == 1)
{
    stateTimer++;
    var playerIsHurt = false;
    
    with (o42__Player)
    {
        if (hurt)
            playerIsHurt = true;
    }
    
    if (stateTimer >= 80 && !playerIsHurt)
    {
        scrBGM(bgm42_stingWin, false);
        subState = 2;
        
        with (o42__Player)
        {
            inCrouch = false;
            aiming = false;
            disableInteraction = true;
            hovering = false;
        }
        
        if (verify(fighter[0]) && verify(fighter[1]))
        {
            if (teamIndex[0] == 3 && teamIndex[1] == 3)
                endState = END_DRAW;
            else if (teamIndex[0] == 3)
                endState = END_P2;
            else if (teamIndex[1] == 3)
                endState = END_P1;
            else if (fighter[0].rings >= ringsRequired && fighter[1].rings >= ringsRequired)
                endState = END_DRAW;
            else if (fighter[0].rings >= ringsRequired)
                endState = END_P1;
            else if (fighter[1].rings >= ringsRequired)
                endState = END_P2;
            else if ((fighter[0].hp + ((2 - teamIndex[0]) * 4)) > (fighter[1].hp + ((2 - teamIndex[1]) * 4)))
                endState = END_P1;
            else if ((fighter[0].hp + ((2 - teamIndex[0]) * 4)) < (fighter[1].hp + ((2 - teamIndex[1]) * 4)))
                endState = END_P2;
            else
                endState = END_DRAW;
        }
        else if (verify(fighter[0]))
        {
            endState = END_P1;
        }
        else if (verify(fighter[1]))
        {
            endState = END_P2;
        }
        else
        {
            endState = END_DRAW;
        }
        
        if (global.attractMode && attractModeGames == 20)
        {
            scr42_Message(scrString("nobody_wins"), 64, 0, global.fontGradient, 16777215);
            scr42_Message(scrString("at_ufo_soft"), 96, 0, global.fontDefault, 16777215);
        }
        else if (endState == END_P1)
        {
            if (objective == OBJECTIVE_KO && mode == MODE_DRAFT)
                scr42_Message(scrString("player_1_wins"), 64, 0, global.fontGradient, 16777215);
            else
                scr42_Message(scrStringVal("x_wins", scrString(charName[char0])), 64, 0, global.fontGradient, 16777215);
        }
        else if (endState == END_P2)
        {
            if (NUM_FIGHTERS == 3)
                scr42_Message(scrStringVal("x_and_y_win", scrString(charName[char1]), scrString(charName[char2])), 64, 0, global.fontGradient, 16777215);
            else if (objective == OBJECTIVE_KO && mode == MODE_DRAFT)
                scr42_Message(scrString("player_2_wins"), 64, 0, global.fontGradient, 16777215);
            else
                scr42_Message(scrStringVal("x_wins", scrString(charName[char1])), 64, 0, global.fontGradient, 16777215);
        }
        else if (endState == END_DRAW)
        {
            scr42_Message(scrString("draw"), 64, 0, global.fontGradient, 16777215);
        }
        
        if (endState == END_P1)
        {
            with (fighter[0])
            {
                winner = true;
                hovering = false;
                inMelee = false;
            }
        }
        
        if (endState == END_P2)
        {
            with (fighter[1])
            {
                winner = true;
                hovering = false;
                inMelee = false;
            }
            
            if (NUM_FIGHTERS == 3)
            {
                with (fighter[2])
                {
                    winner = true;
                    hovering = false;
                    inMelee = false;
                }
            }
        }
        
        stateTimer = 0;
    }
}

if (subState == 2)
{
    with (o42__Player)
    {
        inBlock = false;
        disableInteraction = true;
        invincible = false;
        disableMovement = true;
        disableSpecials = true;
        controller = 0;
    }
    
    stateTimer++;
    
    if ((stateTimer >= 240 && !global.attractMode) || (stateTimer >= 120 && global.attractMode))
    {
        slowMotion = false;
        scrTransition(14, 32, 0, -20, false);
        subState = 3;
    }
}

if (subState == 3)
{
    with (o42__Player)
    {
        disableMovement = true;
        disableSpecials = true;
        inBlock = false;
        invincible = false;
        disableInteraction = true;
        controller = 0;
    }
    
    if (scrTransitionDone())
    {
        with (o42_Message)
            instance_destroy();
        
        if (global.attractMode)
        {
            games[char0]++;
            games[char1]++;
            
            if (endState == END_P1)
                wins[char0]++;
            else if (endState == END_P2)
                wins[char1]++;
            
            scr42_AttractMode();
            exit;
        }
        else if (objective == OBJECTIVE_KO && mode == MODE_DRAFT)
        {
            futureState = STATE_DRAFT;
            exit;
        }
        else if (objective == OBJECTIVE_RING && mode == MODE_DRAFT)
        {
            if (endState == END_P1)
                rrWins[0]++;
            else if (endState == END_P2)
                rrWins[1]++;
            
            if (rrWins[0] >= 5 || rrWins[1] >= 5)
                futureState = STATE_RING_DRAFT_OVER;
            else
                futureState = STATE_RING_DRAFT_INTRO;
            
            match++;
            exit;
        }
        else if (numPlayers == 1)
        {
            if (endState == END_P1)
            {
                charDefeated[char[1]] = true;
                match++;
                rematches = NUM_REMATCHES;
                
                if (match >= 9)
                {
                    if (objective == OBJECTIVE_KO)
                        charWon[char[0]] = true;
                    
                    if (objective == OBJECTIVE_RING)
                        charWonRing[char[0]] = true;
                    
                    if (rematchesUsed == 0)
                        charWonPerfect[char[0]] = true;
                    
                    if (ringsRequired == DEFAULT_RINGS_REQUIRED && startingRings == DEFAULT_STARTING_RINGS && ringDrop == DEFAULT_RING_DROP && ringDropDizzy == DEFAULT_RING_DROP_DIZZY && ringSpawnTime == DEFAULT_RING_SPAWN_TIME)
                    {
                        var numWinners = 0;
                        
                        for (var i = 0; i < 8; i++)
                        {
                            if (charWon[i] || charWonRing[i])
                                numWinners++;
                        }
                        
                        if (numWinners >= CHERRY_GOAL)
                            scrWin(global.CHERRY_WIN);
                        else
                            scrWin(global.GOLD_WIN);
                    }
                }
                
                scrSaveGame(0);
                
                if (match == 8)
                {
                    futureState = STATE_CUTSCENE;
                    exit;
                }
                else if (match == 9)
                {
                    futureState = STATE_GAME_WON;
                    exit;
                }
                else
                {
                    futureState = STATE_LEVEL_INTRO;
                    exit;
                }
            }
            else if (endState == END_DRAW)
            {
                futureState = STATE_LEVEL_INTRO;
                exit;
            }
            else
            {
                futureState = STATE_GAME_OVER;
                exit;
            }
        }
        else if (numPlayers == 2)
        {
            futureState = STATE_CHAR_SELECT;
            exit;
        }
    }
}
