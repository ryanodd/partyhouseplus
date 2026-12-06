function scr28_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o28_Mas)
        {
            var p1score = 0;
            var p2score = 0;
            var p1rank = 6;
            var p2rank = 6;
            
            for (var i = 0; i < 6; i++)
            {
                if (ds_grid_get(dsScore, 0, i) == playerSel[0])
                {
                    p1score = ds_grid_get(dsScore, 1, i);
                    p1rank = i + 1;
                }
                
                if (ds_grid_get(dsScore, 0, i) == playerSel[1])
                {
                    p2score = ds_grid_get(dsScore, 1, i);
                    p2rank = i + 1;
                }
            }
            
            if (p1score > highScore)
                highScore = p1score;
            
            if (p2score > highScore)
                highScore = p2score;
            
            scrWriteReal("highScore", highScore);
            scrWriteReal("totalP1Laps", totalP1Laps);
            scrWriteReal("totalP1Time", totalP1Time);
            var avgP1LapTime;
            
            if (totalP1Laps > 0)
            {
                if ((totalP1Time / totalP1Laps) < 60000)
                {
                    var _mils = totalP1Time / totalP1Laps;
                    avgP1LapTime = _mils / 1000;
                }
                else
                {
                    avgP1LapTime = "--";
                }
            }
            else
            {
                avgP1LapTime = "--";
            }
            
            scrWriteReal("totalP2Laps", totalP1Laps);
            scrWriteReal("totalP2Time", totalP1Time);
            var avgP2LapTime;
            
            if (totalP2Laps > 0)
            {
                if ((totalP2Time / totalP2Laps) < 60000)
                {
                    var _mils = totalP2Time / totalP2Laps;
                    avgP2LapTime = _mils / 1000;
                }
                else
                {
                    avgP2LapTime = "--";
                }
            }
            else
            {
                avgP2LapTime = "--";
            }
            
            scrWriteReal("totalP1Races", totalP1Races);
            scrWriteReal("totalP1RaceTime", totalP1RaceTime);
            var avgP1RaceTime;
            
            if (totalP1Races > 0)
            {
                if ((totalP1RaceTime / totalP1Races) < 3600000)
                {
                    var _mils = totalP1RaceTime / totalP1Races;
                    avgP1RaceTime = _mils / 1000;
                }
                else
                {
                    avgP1RaceTime = "--";
                }
            }
            else
            {
                avgP1RaceTime = "--";
            }
            
            scrWriteReal("totalP2Races", totalP2Races);
            scrWriteReal("totalP2RaceTime", totalP2RaceTime);
            var avgP2RaceTime;
            
            if (totalP2Races > 0)
            {
                if ((totalP2RaceTime / totalP2Races) < 3600000)
                {
                    var _mils = totalP2RaceTime / totalP2Races;
                    avgP2RaceTime = _mils / 1000;
                }
                else
                {
                    avgP2RaceTime = "--";
                }
            }
            else
            {
                avgP2RaceTime = "--";
            }
            
            scrSetRecord(false, highScore);
            scrSetRecord(true, highScore);
            scrSetDetail(1, avgP1LapTime);
            scrSetDetail(2, avgP1RaceTime);
            scrSetDetail(3, avgP2LapTime);
            scrSetDetail(4, avgP2RaceTime);
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 1)
    {
        with (o28_Mas)
        {
            highScore = scrReadReal("highScore", 0);
            totalP1Laps = scrReadReal("totalP1Laps", 0);
            totalP1Time = scrReadReal("totalP1Time", 0);
            totalP2Laps = scrReadReal("totalP2Laps", 0);
            totalP2Time = scrReadReal("totalP2Time", 0);
            totalP1Races = scrReadReal("totalP1Races", 0);
            totalP1RaceTime = scrReadReal("totalP1RaceTime", 0);
            totalP2Races = scrReadReal("totalP2Races", 0);
            totalP2RaceTime = scrReadReal("totalP2RaceTime", 0);
            mostKills = scrReadReal("mostKills", 0);
        }
    }
    
    return false;
}
