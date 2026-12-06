function scr36_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o36_Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            
            for (var i = 0; i <= CHAR_PRESTIGE_END; i++)
                scrWriteReal("charsUsed_" + string(i), charsUsed[i]);
            
            var numCharsUsed = 3;
            
            for (var i = CHAR_START; i <= CHAR_PRESTIGE_END; i++)
                numCharsUsed += charsUsed[i];
            
            scrSetDetail(1, string(numCharsUsed) + "/" + string(NUM_CHARACTERS));
            return false;
        }
    }
    else if (arg0 == 0)
    {
        with (o36_Game)
        {
            for (var i = 0; i < 6; i++)
            {
                scrWriteReal("scenarioWins" + string(i + 1), scenarioWins[i]);
                scrWriteReal("scenarioWinsP1" + string(i + 1), scenarioWinsP1[i]);
                scrWriteReal("scenarioWinsP2" + string(i + 1), scenarioWinsP2[i]);
            }
            
            scrWriteReal("longestStreak", longestStreak);
            
            if (capacity[0] > mostCapacity)
                mostCapacity = capacity[0];
            
            if (capacity[1] > mostCapacity)
                mostCapacity = capacity[1];
            
            scrWriteReal("mostCapacity", mostCapacity);
            
            for (var i = 0; i <= CHAR_PRESTIGE_END; i++)
                scrWriteReal("charsUsed_" + string(i), charsUsed[i]);
            
            for (var i = 0; i <= CHAR_PRESTIGE_END; i++)
                scrWriteReal("charsWon_" + string(i), charsWon[i]);
            
            var scenariosBeat = 0;
            
            for (var i = 0; i < 5; i++)
            {
                if (scenarioWins[i] > 0)
                    scenariosBeat++;
            }
            
            scrSetRecord(false, scenariosBeat);
            scrSetRecord(true, min(99, longestStreak));
            var numCharsWon = 3;
            
            for (var i = CHAR_START; i <= CHAR_PRESTIGE_END; i++)
                numCharsWon += charsWon[i];
            
            scrSetDetail(2, string(numCharsWon) + "/" + string(NUM_CHARACTERS));
            var numCharsUsed = 3;
            
            for (var i = CHAR_START; i <= CHAR_PRESTIGE_END; i++)
                numCharsUsed += charsUsed[i];
            
            scrSetDetail(1, string(numCharsUsed) + "/" + string(NUM_CHARACTERS));
            scrSetDetail(3, string(mostCapacity) + "/" + string(CAPACITY_MAX));
            return true;
        }
    }
    else if (arg0 == 1)
    {
        with (o36_Game)
        {
            for (var i = 0; i < 6; i++)
            {
                scenarioWins[i] = scrReadReal("scenarioWins" + string(i + 1), 0);
                scenarioWinsP1[i] = scrReadReal("scenarioWinsP1" + string(i + 1), 0);
                scenarioWinsP2[i] = scrReadReal("scenarioWinsP2" + string(i + 1), 0);
            }
            
            longestStreak = scrReadReal("longestStreak", 0);
            mostCapacity = scrReadReal("mostCapacity", START_CAPACITY);
            
            for (var i = 0; i <= CHAR_PRESTIGE_END; i++)
                charsUsed[i] = scrReadReal("charsUsed_" + string(i), false);
            
            for (var i = 0; i <= CHAR_PRESTIGE_END; i++)
                charsWon[i] = scrReadReal("charsWon_" + string(i), false);
        }
    }
    
    return false;
}
