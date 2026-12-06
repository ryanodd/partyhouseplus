function scr06_EnemyHandleCutscene()
{
    if (global.g06_inCutscene)
        return true;
    
    if (global.g06_inactive_time > 0)
        return true;
    
    if (global.textboxExists)
        return true;
    
    if (global.g06_game_state == UnknownEnum.Value_100)
        return true;
    
    if (state == UnknownEnum.Value_1 || state == UnknownEnum.Value_2)
    {
        with (myHead)
            visible = false;
        
        with (myBody)
            visible = false;
        
        with (myButt)
            visible = false;
        
        visible = false;
        ballSpeed = 0;
        
        if (miscCount > 0)
            miscCount -= 1;
        else
            instance_destroy();
        
        return true;
    }
    
    return false;
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_100 = 100
}
