function scr50_SaveGame(arg0)
{
    if (arg0 == 99 || arg0 == 0)
    {
        with (o50_Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
            
            for (var i = 0; i < NUM_SCENARIOS; i++)
                scrWriteReal("scenarioWins_" + string(i), scenarioWins[i]);
            
            if (scenarioWins[7])
                highestScenario = 8;
            else if (scenarioWins[6])
                highestScenario = 7;
            else if (scenarioWins[5])
                highestScenario = 6;
            else if (scenarioWins[4])
                highestScenario = 5;
            else if (scenarioWins[3])
                highestScenario = 4;
            else if (scenarioWins[2])
                highestScenario = 3;
            else if (scenarioWins[1])
                highestScenario = 2;
            else if (scenarioWins[0])
                highestScenario = 1;
            else
                highestScenario = 0;
            
            for (var i = 0; i < NUM_GODS; i++)
                scrWriteReal("godPicks" + string(i), godPicks[i]);
            
            if (highestScenario != 0)
            {
                scrSetRecord(false, highestScenario);
                scrSetRecord(true, highestScenario);
            }
            
            scrSetDetail(1, godPicks[0]);
            scrSetDetail(2, godPicks[1]);
            scrSetDetail(3, godPicks[2]);
            scrSetDetail(4, godPicks[3]);
            scrSetDetail(5, godPicks[4]);
        }
        
        if (arg0 == 0)
            return true;
        else
            return false;
    }
    else if (arg0 == 1)
    {
        with (o50_Game)
        {
            saveFileExists = scrReadSaveStatus();
            newGameStarted = scrReadNewGameStatus();
            
            for (var i = 0; i < NUM_SCENARIOS; i++)
                scenarioWins[i] = scrReadReal("scenarioWins_" + string(i), 0);
            
            if (scenarioWins[7])
                highestScenario = 8;
            else if (scenarioWins[6])
                highestScenario = 7;
            else if (scenarioWins[5])
                highestScenario = 6;
            else if (scenarioWins[4])
                highestScenario = 5;
            else if (scenarioWins[3])
                highestScenario = 4;
            else if (scenarioWins[2])
                highestScenario = 3;
            else if (scenarioWins[1])
                highestScenario = 2;
            else if (scenarioWins[0])
                highestScenario = 1;
            else
                highestScenario = 0;
            
            for (var i = 0; i < NUM_GODS; i++)
                godPicks[i] = scrReadReal("godPicks" + string(i), 0);
        }
    }
    
    return false;
}
