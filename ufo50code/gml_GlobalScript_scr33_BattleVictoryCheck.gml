function scr33_BattleVictoryCheck()
{
    if (ds_list_empty(battleList[1]) && ds_list_empty(battleList[2]))
    {
        winner = false;
        return true;
    }
    
    if (ds_list_empty(battleList[1]))
    {
        winner = 2;
        return true;
    }
    
    if (ds_list_empty(battleList[2]))
    {
        winner = 1;
        return true;
    }
    
    return false;
}
