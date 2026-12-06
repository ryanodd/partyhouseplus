function scr08_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o08_Mas)
        {
            if ((global.gv08_stage_highest + 1) > highestLevel)
                highestLevel = global.gv08_stage_highest + 1;
            
            scrWriteReal("highestLevel", highestLevel);
            var sumOfAllScores = 0;
            
            for (var i = 0; i < 20; i++)
                sumOfAllScores += global.gv08_score[i];
            
            sumOfAllScores += (global.gv08_lives * 100);
            
            if (sumOfAllScores > highestScore)
                highestScore = sumOfAllScores;
            
            scrWriteReal("highestScore", highestScore);
            var scoreTotal = 0;
            
            for (var i = 0; i < 4; i++)
                scoreTotal += global.gv08_score[i];
            
            if (scoreTotal > topScore1)
                topScore1 = scoreTotal;
            
            scoreTotal = 0;
            
            for (var i = 4; i < 8; i++)
                scoreTotal += global.gv08_score[i];
            
            if (scoreTotal > topScore2)
                topScore2 = scoreTotal;
            
            scoreTotal = 0;
            
            for (var i = 8; i < 12; i++)
                scoreTotal += global.gv08_score[i];
            
            if (scoreTotal > topScore3)
                topScore3 = scoreTotal;
            
            scoreTotal = 0;
            
            for (var i = 12; i < 16; i++)
                scoreTotal += global.gv08_score[i];
            
            if (scoreTotal > topScore4)
                topScore4 = scoreTotal;
            
            scoreTotal = 0;
            
            for (var i = 16; i < 20; i++)
                scoreTotal += global.gv08_score[i];
            
            if (scoreTotal > topScore5)
                topScore5 = scoreTotal;
            
            scrWriteReal("topScore1", topScore1);
            scrWriteReal("topScore2", topScore2);
            scrWriteReal("topScore3", topScore3);
            scrWriteReal("topScore4", topScore4);
            scrWriteReal("topScore5", topScore5);
            scrSetRecord(false, highestLevel);
            scrSetRecord(true, highestScore);
            
            if (highestLevel >= 1)
                scrSetDetail(1, topScore1);
            
            if (highestLevel >= 2)
                scrSetDetail(2, topScore2);
            
            if (highestLevel >= 3)
                scrSetDetail(3, topScore3);
            
            if (highestLevel >= 4)
                scrSetDetail(4, topScore4);
            
            if (highestLevel >= 5)
                scrSetDetail(5, topScore5);
            
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, CHERRY_GOAL);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        if (arg0 == 99)
        {
            with (o08_mg_Mas)
            {
                for (var i = 0; i < 50; i++)
                    scrWriteReal("mgScore" + string(i), scores[i]);
            }
        }
        
        return false;
    }
    else if (arg0 == 1)
    {
        with (o08_Mas)
        {
            highestLevel = scrReadReal("highestLevel", 0);
            highestScore = scrReadReal("highestScore", 0);
            topScore1 = scrReadReal("topScore1", 0);
            topScore2 = scrReadReal("topScore2", 0);
            topScore3 = scrReadReal("topScore3", 0);
            topScore4 = scrReadReal("topScore4", 0);
            topScore5 = scrReadReal("topScore5", 0);
        }
        
        with (o08_mg_Mas)
        {
            for (var i = 0; i < 50; i++)
            {
                scores[i] = scrReadReal("mgScore" + string(i), 0);
                totalScore += scores[i];
            }
            
            if (totalScore > 999999)
                totalScore = 999999;
        }
        
        return false;
    }
}
