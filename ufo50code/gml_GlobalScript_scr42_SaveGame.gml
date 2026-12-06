function scr42_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o42_Game)
        {
            if (mode != MODE_DRAFT)
            {
                if (match > highestMatch)
                    highestMatch = match;
                
                scrWriteReal("highestMatch", highestMatch);
            }
            
            var numPerfects = 0;
            var numTried = 0;
            
            for (var i = 0; i < 8; i++)
            {
                scrWriteReal("win" + string(i), charWon[i]);
                scrWriteReal("winRing" + string(i), charWonRing[i]);
                scrWriteReal("winPerfect" + string(i), charWonPerfect[i]);
                
                if (charWonPerfect[i])
                    numPerfects++;
                
                scrWriteReal("charTried" + string(i), charTried[i]);
                
                if (charTried[i])
                    numTried++;
            }
            
            if (match >= 9)
            {
                if (rematchesUsed < leastRematchesUsed)
                    leastRematchesUsed = rematchesUsed;
                
                scrWriteReal("leastRematchesUsed", leastRematchesUsed);
            }
            
            var numWinners = 0;
            
            for (var i = 0; i < 8; i++)
            {
                if (charWon[i] || charWonRing[i])
                    numWinners++;
            }
            
            scrSetRecord(false, highestMatch);
            scrSetRecord(true, numWinners);
            scrSetDetail(1, string(numTried) + "/8");
            
            if (leastRematchesUsed < 9)
                scrSetDetail(2, string(leastRematchesUsed));
            else
                scrSetDetail(2, "--");
            
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, -1);
            scrWriteReal("challenge", challenge);
            scrWriteReal("brazzControlFlip", brazzControlFlip);
            scrWriteReal("objective", objective);
            scrWriteReal("ringsRequired", ringsRequired);
            scrWriteReal("startingRings", startingRings);
            scrWriteReal("hpAmount", hpAmount);
            scrWriteReal("ringDrop", ringDrop);
            scrWriteReal("ringDropDizzy", ringDropDizzy);
            scrWriteReal("ringSpawnTime", ringSpawnTime);
            scrWriteReal("matchLength", matchLength);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o42_Game)
        {
            highestMatch = scrReadReal("highestMatch", false);
            leastRematchesUsed = scrReadReal("leastRematchesUsed", 9);
            
            for (var i = 0; i < 8; i++)
            {
                charWon[i] = scrReadReal("win" + string(i), false);
                charWonRing[i] = scrReadReal("winRing" + string(i), false);
                charWonPerfect[i] = scrReadReal("winPerfect" + string(i), false);
                charTried[i] = scrReadReal("charTried" + string(i), false);
            }
            
            challenge = scrReadReal("challenge", DEFAULT_CHALLENGE);
            objective = scrReadReal("objective", OBJECTIVE_RING);
            ringsRequired = scrReadReal("ringsRequired", DEFAULT_RINGS_REQUIRED);
            startingRings = scrReadReal("startingRings", DEFAULT_STARTING_RINGS);
            hpAmount = scrReadReal("hpAmount", 4);
            ringDrop = scrReadReal("ringDrop", DEFAULT_RING_DROP);
            ringDropDizzy = scrReadReal("ringDropDizzy", DEFAULT_RING_DROP_DIZZY);
            ringSpawnTime = scrReadReal("ringSpawnTime", DEFAULT_RING_SPAWN_TIME);
            matchLength = scrReadReal("matchLength", 3150);
            brazzControlFlip = scrReadReal("brazzControlFlip", DEFAULT_ANTI_GRAV_SETTING);
        }
    }
    
    return false;
}
