function scr23_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o23_Mas)
        {
            if (arg0 == 0)
            {
                for (var i = 0; i < 8; i++)
                {
                    var _contestant = ds_grid_get(dsScore, ST_CONTESTANT_ID, i);
                    var _score = global.g23_scoreArray[_contestant];
                    
                    if (_contestant == 0 || (_contestant == 1 && global.numPlayers == 2))
                    {
                        if (_score < global.g23_bestScore)
                            global.g23_bestScore = _score;
                    }
                }
            }
            
            scrWriteReal("global.g23_bestScore", global.g23_bestScore);
            
            if (global.g23_holeInOnes > global.g23_mostHoleInOnes)
                global.g23_mostHoleInOnes = global.g23_holeInOnes;
            
            scrWriteReal("global.g23_mostHoleInOnes", global.g23_mostHoleInOnes);
            var golfersUsed = 0;
            
            for (var i = 0; i < 7; i++)
            {
                scrWriteReal("golferUsage" + string(i), global.g23_golferUsage[i]);
                trace("GOLFER USAGE", string(global.g23_golferUsage[i]), string(i));
                
                if (global.g23_golferUsage[i] > 0)
                    golfersUsed++;
            }
            
            trace("GOLFERS USED TOTAL", string(golfersUsed));
            
            if (global.g23_bestScore < 255)
            {
                scrSetRecord(false, global.g23_bestScore);
                scrSetRecord(true, global.g23_bestScore);
            }
            else
            {
                scrSetRecord(false, "--");
                scrSetRecord(true, "--");
            }
            
            scrSetDetail(1, golfersUsed);
            scrSetDetail(2, global.g23_mostHoleInOnes);
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 1)
    {
        with (o23_Mas)
        {
            for (var i = 0; i < 7; i++)
                global.g23_golferUsage[i] = scrReadReal("golferUsage" + string(i), 0);
            
            global.g23_bestScore = scrReadReal("global.g23_bestScore", 255);
            global.g23_mostHoleInOnes = scrReadReal("global.g23_mostHoleInOnes", 0);
        }
    }
    
    return false;
}
