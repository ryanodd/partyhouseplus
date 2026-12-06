if (playMode == DEMO)
{
    futureState = STATE_PLAY;
}
else if (numPlayers == 1 || playMode == COOP)
{
    if (subState == 0)
    {
        with (o43_Athlete)
        {
            disableMovement = true;
            disableAI = true;
            scrInputClear();
            deltaX = 0;
            deltaY = 0;
        }
        
        if (fire2pressed)
            subState = 1;
    }
    
    if (subState == 1)
    {
        subState = 2;
        scrTransition(7, 32, 0, -1, true);
    }
    
    if (subState == 2)
    {
        if (scrTransitionDone())
            subState = 3;
    }
    
    if (subState == 3)
    {
        subState = 4;
        cutScene = false;
        cutLength = 0;
        cutPos = 0;
        var japes = -4;
        var gregor = -4;
        var derk = -4;
        var bea = -4;
        var yoka = -4;
        var marc = -4;
        var blorgPlayer = -4;
        
        with (o43_Athlete)
        {
            if (charID == other.JON)
                japes = id;
            
            if (charID == other.GREG)
                gregor = id;
            
            if (charID == other.DERK)
                derk = id;
            
            if (charID == other.BEA)
                bea = id;
            
            if (charID == other.CHRIS)
                yoka = id;
            
            if (charID == other.MARK)
                marc = id;
            
            if (charID == other.BLORG && team == 1)
                blorgPlayer = id;
        }
        
        if (verify(japes) && verify(blorgPlayer) && verify(derk))
        {
            if (japes.team != derk.team)
            {
                cutScene[cutLength][0] = japes;
                cutScene[cutLength][1] = scrStringManual("game_meta_message_43_4", 0);
                cutLength++;
                cutScene[cutLength][0] = derk;
                cutScene[cutLength][1] = scrStringManual("game_meta_message_43_5", 0);
                cutLength++;
                cutScene[cutLength][0] = blorgPlayer;
                cutScene[cutLength][1] = scrStringManual("game_meta_message_43_6", 0);
                cutLength++;
            }
        }
        else if (verify(japes) && verify(gregor))
        {
            if (japes.team != gregor.team)
            {
                cutScene[cutLength][0] = gregor;
                cutScene[cutLength][1] = scrStringExt("cut_japes_gregor_1", 0, 88, 0);
                cutLength++;
                cutScene[cutLength][0] = gregor;
                cutScene[cutLength][1] = scrStringExt("cut_japes_gregor_2", 0, 88, 0);
                cutLength++;
                cutScene[cutLength][0] = japes;
                cutScene[cutLength][1] = scrStringExt("cut_japes_gregor_3", 0, 88, 0);
                cutLength++;
                cutScene[cutLength][0] = japes;
                cutScene[cutLength][1] = scrStringExt("cut_japes_gregor_4", 0, 88, 0);
                cutLength++;
                cutScene[cutLength][0] = gregor;
                cutScene[cutLength][1] = scrStringExt("cut_japes_gregor_5", 0, 88, 0);
                cutLength++;
            }
        }
        else if (verify(derk) && verify(bea))
        {
            if (derk.team != bea.team)
            {
                cutScene[cutLength][0] = bea;
                cutScene[cutLength][1] = scrStringExt("cut_derk_bea_1", 0, 88, 0);
                cutLength++;
                cutScene[cutLength][0] = bea;
                cutScene[cutLength][1] = scrStringExt("cut_derk_bea_2", 0, 88, 0);
                cutLength++;
                cutScene[cutLength][0] = derk;
                cutScene[cutLength][1] = scrStringExt("cut_derk_bea_3", 0, 88, 0);
                cutLength++;
            }
        }
        
        if (!is_array(cutScene))
        {
            if (game == 5)
            {
                cutScene[cutLength][0] = a1;
                cutScene[cutLength][1] = scrStringExt("cut_zobo_1", 0, 88, 0);
                cutLength++;
                cutScene[cutLength][0] = a3;
                cutScene[cutLength][1] = scrStringExt("cut_zobo_2", 0, 88, 0);
                cutLength++;
                cutScene[cutLength][0] = a4;
                cutScene[cutLength][1] = scrStringExt("cut_zobo_3", 0, 88, 0);
                cutLength++;
            }
            else if (game == 6)
            {
                cutScene[cutLength][0] = a3;
                cutScene[cutLength][1] = scrStringExt("cut_blorg_1", 0, 88, 0);
                cutLength++;
                cutScene[cutLength][0] = a3;
                cutScene[cutLength][1] = scrStringExt("cut_blorg_2", 0, 88, 0);
                cutLength++;
                cutScene[cutLength][0] = a3;
                cutScene[cutLength][1] = scrStringExt("cut_blorg_3", 0, 88, 0);
                cutLength++;
                cutScene[cutLength][0] = a3;
                cutScene[cutLength][1] = scrStringExt("cut_blorg_4", 0, 88, 0);
                cutLength++;
                cutScene[cutLength][0] = a3;
                cutScene[cutLength][1] = scrStringExt("cut_blorg_5", 0, 88, 0);
                cutLength++;
                cutScene[cutLength][0] = a4;
                cutScene[cutLength][1] = scrStringExt("cut_blorg_6", 0, 88, 0);
                cutLength++;
            }
            else if (verify(yoka) && verify(marc))
            {
                if (yoka.team != marc.team)
                {
                    cutScene[cutLength][0] = yoka;
                    cutScene[cutLength][1] = scrStringExt("cut_yoka_marc_1", 0, 88, 0);
                    cutLength++;
                    cutScene[cutLength][0] = marc;
                    cutScene[cutLength][1] = scrStringExt("cut_yoka_marc_2", 0, 88, 0);
                    cutLength++;
                }
            }
        }
        
        if (!is_array(cutScene))
        {
            tauntText = chars[athlete[3]][TAUNT];
            cutScene[cutLength][0] = a3;
            cutScene[cutLength][1] = tauntText;
            cutLength++;
        }
    }
    
    if (subState == 4)
    {
        scrSfxLoop(soundDialogue, 70);
        subState = 5;
        var currSpeaker = cutScene[cutPos][0];
        var currID;
        
        with (currSpeaker)
            currID = charID;
        
        scrMessageSet(chars[currID][NAME] + ": " + cutScene[cutPos][1]);
        scrMessageInsertBreaks(176);
        
        with (o43_Athlete)
            talking = false;
        
        with (currSpeaker)
            talking = true;
    }
    
    if (subState == 5)
    {
        if (textMessagePos >= textMessageLength)
            mute(soundDialogue);
        
        if (fire2pressed && textMessagePos < textMessageLength)
        {
            mute(soundDialogue);
            textMessagePos = textMessageLength;
        }
        else if (fire2pressed)
        {
            cutPos++;
            
            if (cutPos < cutLength)
                subState = 4;
            else
                subState = 6;
        }
        else if (fire1pressed)
        {
            mute(soundDialogue);
            subState = 6;
        }
    }
    
    if (subState == 6)
    {
        scrMessageSet("");
        cutscene = false;
        
        with (o43_Athlete)
            talking = false;
        
        futureState = STATE_PLAY;
    }
}
else if (numPlayers == 2 && playMode == VS)
{
    if (subState <= 2)
    {
        if (stateTimer == 0)
        {
            stateTimer = 56;
            subState++;
        }
        
        stateTimer--;
        
        with (o43_Athlete)
        {
            disableMovement = true;
            disableAI = true;
        }
    }
    
    if (subState == 3)
        futureState = STATE_PLAY;
}
