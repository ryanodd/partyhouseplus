if (subState == 0)
{
    subState = 1;
    
    if (objective == OBJECTIVE_RING)
        matchTimer = 50;
    else if (mode == MODE_NORMAL && objective == OBJECTIVE_KO)
        matchTimer = matchLength;
    else if (mode == MODE_DRAFT && objective == OBJECTIVE_KO)
        matchTimer = matchLength * 2;
    
    matchTimerFormatted = ceil(matchTimer / 50);
    spawnTimer[0] = 0;
    spawnTimer[1] = 0;
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer == 16)
    {
        muteBGM();
        scrSfx(soundCountIn, 50);
        scr42_Message(scrString("ready"), 64, 48, global.fontGradient, 16777215);
    }
    
    if (stateTimer == 80)
    {
        scrSfx(soundCountIn, 50);
        scr42_Message(scrString("set"), 64, 48, global.fontGradient, 16777215);
    }
    
    if (stateTimer >= 144)
    {
        scrBGM(battleBGM[currTheme]);
        mute(soundCountIn);
        scr42_Message(scrString("fight"), 64, 48, global.fontGradient, 16777215);
        futureState = STATE_PLAY;
        
        for (var p = 0; p < NUM_FIGHTERS; p++)
        {
            with (fighter[p])
            {
                disableMovement = false;
                disableSpecials = false;
                disableAI = false;
                
                if (fire2)
                    fire2pressed = true;
                
                if (fire1)
                    fire1pressed = true;
            }
        }
    }
}
