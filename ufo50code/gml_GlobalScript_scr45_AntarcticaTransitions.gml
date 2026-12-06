function scr45_AntarcticaTransitions()
{
    switch (state)
    {
        case 32:
            modeTransition = approach(modeTransition, 1536, 32);
            
            if (modeTransition == 1536)
                scr45_MissionStart(11);
            
            break;
        
        case 33:
            modeTransition = approach(modeTransition, 1536, 32);
            
            if (modeTransition == 1536)
                scr45_MissionStart(14);
            
            break;
        
        case 34:
            modeTransition = approach(modeTransition, 1536, 32);
            
            if (modeTransition == 1536)
                scr45_MissionStart(12);
            
            break;
        
        case 35:
            modeTransition = approach(modeTransition, 1536, 32);
            
            if (modeTransition == 1536)
                scr45_MissionStart(31);
            
            break;
        
        case 36:
            modeTransition = approach(modeTransition, 1536, 32);
            
            if (modeTransition == 1536)
                scr45_MissionStart(34);
            
            break;
        
        case 37:
            modeTransition = approach(modeTransition, 1536, 32);
            
            if (modeTransition == 1536)
            {
                trace("Save Scores");
                global.currCutscene = UnknownEnum.Value_8;
                
                if (score_45[4] > best_45[4])
                    best_45[4] = score_45[4];
                
                global.gv45_stage = 4;
                scrSaveGame(0);
                global.gv45_stage = 5;
                scrSaveGame(0);
                instance_create(0, 0, oCutsceneControl);
                state = 38;
            }
            
            break;
    }
}

enum UnknownEnum
{
    Value_8 = 8
}
