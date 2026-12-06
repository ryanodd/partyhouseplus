function scr45_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        if (verify(o45__Game))
        {
            with (o45__Game)
            {
                scrWriteReal("missionsWon", missionsWon);
                trace("Saving 45", global.gv45_stage);
                
                if (global.gv45_stage == 0 || global.gv45_stage == -1)
                    scrWriteReal("level1_score_last", score_45[0]);
                
                if (global.gv45_stage == 1 || global.gv45_stage == -1)
                    scrWriteReal("level2_score_last", score_45[1]);
                
                if (global.gv45_stage == 2 || global.gv45_stage == -1)
                    scrWriteReal("level3_score_last", score_45[2]);
                
                if (global.gv45_stage == 3 || global.gv45_stage == -1)
                    scrWriteReal("level4_score_last", score_45[3]);
                
                if (global.gv45_stage == 4 || global.gv45_stage == -1)
                    scrWriteReal("level5_score_last", score_45[4]);
                
                if (global.gv45_stage == 0 || global.gv45_stage == -1)
                {
                    scrWriteReal("level1_best", best_45[0]);
                    scrSetDetail(1, best_45[0]);
                }
                
                if (global.gv45_stage == 1 || global.gv45_stage == -1)
                {
                    scrWriteReal("level2_best", best_45[1]);
                    scrSetDetail(2, best_45[1]);
                }
                
                if (global.gv45_stage == 2 || global.gv45_stage == -1)
                {
                    scrWriteReal("level3_best", best_45[2]);
                    scrSetDetail(3, best_45[2]);
                }
                
                if (global.gv45_stage == 3 || global.gv45_stage == -1)
                {
                    scrWriteReal("level4_best", best_45[3]);
                    scrSetDetail(4, best_45[3]);
                }
                
                if (global.gv45_stage == 4 || global.gv45_stage == -1)
                {
                    scrWriteReal("level5_best", best_45[4]);
                    scrSetDetail(5, best_45[4]);
                }
                
                scrWriteReal("owls_rescued", owlsRescued);
                scrSetDetail(6, owlsRescued);
                scrSetRecord(false, missionsWon);
                
                if (global.gv45_stage == 5 || global.gv45_stage == -1)
                {
                    if (scr45_GetScoreTotal() > (best_45[0] + best_45[1] + best_45[2] + best_45[3] + best_45[4]))
                        scrWriteReal("best_total", scr45_GetScoreTotal());
                    
                    if (global.gv45_stage == 5 && scr45_GetScoreTotal() > postGoldScore)
                    {
                        postGoldScore = scr45_GetScoreTotal();
                        scrWriteReal("postGold", postGoldScore);
                        scrSetRecord(true, postGoldScore);
                    }
                }
                
                scrSetGoal(global.GOLD_WIN, -1);
                scrSetGoal(global.CHERRY_WIN, -1);
                scrSetGoal(global.GARDEN_WIN, -1);
            }
        }
        else if (global.gv45_stage == 0)
        {
            scrWriteReal("level1_score_last", 0);
            scrWriteReal("level2_score_last", 0);
            scrWriteReal("level3_score_last", 0);
            scrWriteReal("level4_score_last", 0);
            scrWriteReal("level5_score_last", 0);
        }
        
        return false;
    }
    else
    {
        var _ob = o45__Game;
        
        if (instance_exists(oCutsceneControl))
            _ob = oCutsceneControl;
        
        _ob.score_45[0] = scrReadReal("level1_score_last", 0);
        _ob.score_45[1] = scrReadReal("level2_score_last", 0);
        _ob.score_45[2] = scrReadReal("level3_score_last", 0);
        _ob.score_45[3] = scrReadReal("level4_score_last", 0);
        _ob.score_45[4] = scrReadReal("level5_score_last", 0);
        
        if (_ob == oCutsceneControl)
        {
            scrWriteReal("level1_score_last", 0);
            scrWriteReal("level2_score_last", 0);
            scrWriteReal("level3_score_last", 0);
            scrWriteReal("level4_score_last", 0);
            scrWriteReal("level5_score_last", 0);
        }
        
        _ob.best_45[0] = scrReadReal("level1_best", 0);
        _ob.best_45[1] = scrReadReal("level2_best", 0);
        _ob.best_45[2] = scrReadReal("level3_best", 0);
        _ob.best_45[3] = scrReadReal("level4_best", 0);
        _ob.best_45[4] = scrReadReal("level5_best", 0);
        _ob.postGoldScore = scrReadReal("postGold", 0);
        
        if (instance_exists(o45__Game))
        {
            owlsRescued = scrReadReal("owls_rescued", 0);
            missionsWon = scrReadReal("missionsWon", 0);
        }
    }
    
    return false;
}
