if (subState == 0)
{
    subState = 1;
    roundedTime = round((matchTimer / 100) * 3);
    warningX = 0;
    stateTimer = -30;
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer == 0 || stateTimer == 30 || stateTimer == 60)
        scrSfx(soundTimer, 20);
    
    if (stateTimer > 90)
    {
        mute(soundTimer);
        
        if (global.cheatID != 3)
        {
            if (numPlayers == 1)
                scrBGM(bgm49_gameplay);
            else
                scrBGM(bgm49_versus);
        }
        
        with (o49_Racer)
        {
            moveCurrent = faceDirection;
            movePrev = faceDirection;
            stopMovement = false;
        }
        
        futureState = STATE_PLAY;
    }
}
