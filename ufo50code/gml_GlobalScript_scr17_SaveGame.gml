function scr17_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o17__Game)
        {
            if (myScore > highScore)
            {
                highScore = myScore;
                scrWriteReal("highScore", highScore);
            }
            
            waveConverted = wave + (0.1 * subwave);
            
            if (waveConverted > real(highestWave))
            {
                highestWave = string_format(waveConverted, 1, 1);
                scrWriteString("highestWave", highestWave);
            }
            
            scrSetRecord(false, highestWave);
            scrSetRecord(true, highScore);
            trace("MULTIPLIER SAVED:", highestMultiplier);
            scrWriteReal("highestMultiplier", highestMultiplier);
            scrSetDetail(1, highestMultiplier);
            
            if (global.g17_pType == 0)
            {
                if (myScore > grayHighScore)
                    grayHighScore = myScore;
            }
            else if (global.g17_pType == 1)
            {
                if (myScore > yellowHighScore)
                    yellowHighScore = myScore;
            }
            else if (global.g17_pType == 2)
            {
                if (myScore > redHighScore)
                    redHighScore = myScore;
            }
            
            scrWriteReal("grayHighScore", grayHighScore);
            scrWriteReal("yellowHighScore", yellowHighScore);
            scrWriteReal("redHighScore", redHighScore);
            scrSetDetail(2, grayHighScore);
            scrSetDetail(3, yellowHighScore);
            scrSetDetail(4, redHighScore);
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 1)
    {
        with (o17__Game)
        {
            highScore = scrReadReal("highScore", 0);
            highestWave = scrReadString("highestWave", "1.0");
            highestMultiplier = scrReadReal("highestMultiplier", 1);
            grayHighScore = scrReadReal("grayHighScore", 0);
            yellowHighScore = scrReadReal("yellowHighScore", 0);
            redHighScore = scrReadReal("redHighScore", 0);
            trace("MULTIPLIER LOADED:", highestMultiplier);
        }
    }
    
    return false;
}
