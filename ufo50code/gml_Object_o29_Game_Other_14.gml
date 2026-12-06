if (subState == 0)
{
    if (stateTimer++ >= 400)
    {
        muteBGM();
        scrTransition(-1, 30, 0, -1000, false);
        subState++;
    }
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        if (gotoLevel < array_length(bestScores[global.numPlayers]))
        {
            if ((myLives + 1) > bestScores[global.numPlayers][gotoLevel])
            {
                var _diff = (myLives + 1) - bestScores[global.numPlayers][gotoLevel];
                bestScores[global.numPlayers][gotoLevel] = myLives + 1;
                var i = gotoLevel + 1;
                
                while (i <= 11)
                {
                    if (bestScores[global.numPlayers][i] != 0)
                        bestScores[global.numPlayers][i] += _diff;
                    
                    i++;
                }
                
                if (finalLives[global.numPlayers] != 0)
                    finalLives[global.numPlayers] += _diff;
                
                newLifeRecordTimer = 192;
                newLifeRecordLvl = gotoLevel;
            }
        }
        
        if (gotoLevel > highestLevel[global.numPlayers])
        {
            highestLevel[global.numPlayers] = gotoLevel;
            lvlUnlockTimer = 192;
            newLifeRecordTimer = 0;
        }
        
        if (newLifeRecordTimer > 0 && lvlUnlockTimer == 0)
            scrSfx(soundNewLifeRecord, 80);
        
        scrSaveGame(0);
        room_restart();
        
        if (lvl == 11)
        {
            if ((myLives + 1) >= CHERRY_GOAL)
                scrWin(2);
            else
                scrWin(1);
            
            futureState = STATE_GAME_ENDING;
        }
        else
        {
            if (lvlUnlockTimer)
                lvl = gotoLevel;
            
            futureState = STATE_LEVEL_SELECT;
            
            if (global.cheatID == 2)
                futureState = STATE_LEVEL_INTRO;
        }
    }
}
