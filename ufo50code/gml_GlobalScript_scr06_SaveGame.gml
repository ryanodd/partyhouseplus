function scr06_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o06__Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
            return false;
        }
    }
    else if (arg0 == 0)
    {
        with (o06__Game)
        {
            if (instance_exists(o06_zPlayer))
            {
                if (savePosition)
                {
                    scrWriteReal("flagX", flagX);
                    scrWriteReal("flagY", flagY);
                    scrWriteReal("golfX", o06_zPlayer.x);
                    scrWriteReal("golfY", o06_zPlayer.y);
                    savePosition = false;
                }
                
                scrWriteReal("golfStrokesMax", golfStrokesMax);
                scrWriteReal("golfSandRoll", golfSandRoll);
                scrWriteReal("golfWaterRoll", golfWaterRoll);
                scrWriteReal("golfBuster", golfBuster);
                scrWriteReal("golfBrake", golfBrake);
                scrWriteReal("totalStrokesUsed", totalStrokesUsed);
                var _percentComplete = scr06_CalcPercentCompletion();
                var _numTees = 0;
                
                for (var i = 0; i < 4; i++)
                {
                    scrWriteReal("tee" + string(i + 1), teesFound[i]);
                    _numTees += teesFound[i];
                }
                
                var _numClubs = 0;
                var _numParbots = 0;
                var _numNPCs = 0;
                
                for (var i = 0; i < 20; i++)
                {
                    scrWriteReal("clubs" + string(i), clubs[i]);
                    scrWriteReal("parBot" + string(i), parbot[i]);
                    scrWriteString("npcRescue" + string(i), npcRescue[i]);
                    
                    if (clubs[i])
                        _numClubs++;
                    
                    if (parbot[i])
                        _numParbots++;
                    
                    if (npcRescue[i] != "")
                        _numNPCs++;
                }
                
                scrSetRecord(false, _percentComplete);
                scrSetRecord(true, _percentComplete);
                scrSetDetail(1, _numClubs);
                scrSetDetail(2, _numParbots);
                scrSetDetail(3, _numNPCs);
                scrSetDetail(4, totalStrokesUsed);
            }
            
            return true;
        }
    }
    else if (arg0 == 1)
    {
        if (instance_exists(o06__Game))
        {
            flagX = scrReadReal("flagX", -1);
            flagY = scrReadReal("flagY", -1);
            golfX = scrReadReal("golfX", 24);
            golfY = scrReadReal("golfY", 24);
            golfStrokesMax = scrReadReal("golfStrokesMax", 20);
            golfStrokes = golfStrokesMax;
            golfSandRoll = scrReadReal("golfSandRoll", 0);
            golfWaterRoll = scrReadReal("golfWaterRoll", 0);
            golfBuster = scrReadReal("golfBuster", 0);
            golfBrake = scrReadReal("golfBrake", 0);
            o06__Game.totalStrokesUsed = scrReadReal("totalStrokesUsed", 0);
            
            for (var i = 0; i < 4; i++)
                o06__Game.teesFound[i] = scrReadReal("tee" + string(i + 1), 0);
            
            tee1 = scrReadReal("tee1", 0);
            tee2 = scrReadReal("tee2", 0);
            tee3 = scrReadReal("tee3", 0);
            tee4 = scrReadReal("tee4", 0);
            
            for (var i = 0; i < 20; i++)
            {
                o06__Game.clubs[i] = scrReadReal("clubs" + string(i), 0);
                o06__Game.parbot[i] = scrReadReal("parBot" + string(i), 0);
                o06__Game.npcRescue[i] = scrReadString("npcRescue" + string(i), "");
            }
            
            startedNewGame = !scrReadNewGameStatus();
        }
    }
    
    return false;
}
