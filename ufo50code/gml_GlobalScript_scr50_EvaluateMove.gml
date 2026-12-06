function scr50_EvaluateMove(arg0, arg1, arg2, arg3)
{
    if (map[arg0][arg1].frozen)
        exit;
    
    var unitCheck = 0;
    
    for (var ii = 0; ii < NUM_UNITS; ii++)
        unitCheck += map[arg0][arg1].units[ii];
    
    if (unitCheck == 0)
        exit;
    
    if (map[arg2][arg3].owner == opp && oppCastles < CASTLES_TO_WIN)
    {
        if (AI_SPYING || aiKnowledge[arg2][arg3])
        {
            if (!AI_COMBAT_PREDICTION)
            {
                if (myUnitTotals[arg0][arg1] <= (0.5 * oppUnitTotals[arg2][arg3]))
                    exit;
                
                if (map[arg2][arg3].units[BOMBERS] > 0 && map[arg0][arg1].units[ARCHERS] == 0 && map[arg0][arg1].units[PRIESTS] == 0 && map[arg0][arg1].units[BOMBERS] == 0)
                    exit;
                
                if (map[arg2][arg3].units[KNIGHTS] > 0 && map[arg0][arg1].units[SOLDIERS] == 0 && map[arg0][arg1].units[KNIGHTS] == 0 && map[arg0][arg1].units[PRIESTS] == 0 && map[arg0][arg1].units[BOMBERS] == 0 && map[arg0][arg1].units[ARCHERS] > 0)
                    exit;
            }
            else
            {
                scr50_PredictBattle(map[arg0][arg1].units, map[arg2][arg3].units, map[arg2][arg3].terrain, false, player);
                
                if ((oppCombatValue - myCombatValue) >= 40)
                    exit;
            }
        }
    }
    
    if (myCastles >= CASTLES_TO_WIN && map[arg0][arg1].owner == player && map[arg0][arg1].terrain <= 2)
        exit;
    
    borderMod = 0;
    
    if (map[arg2][arg3].owner != player)
    {
        if ((abs(arg0 - arg2) + abs(arg1 - arg3)) == 1)
            borderMod = 5;
    }
    
    var insert = instance_create(-32, -32, o50_Move);
    
    if (!verify(insert))
        return false;
    
    insert.toX = arg2;
    insert.toY = arg3;
    insert.fromX = arg0;
    insert.fromY = arg1;
    insert.val = (4 * ownValue[arg2][arg3]) - (holdValue[arg0][arg1] - borderMod);
    
    if (insert.val < 1)
        insert.val = 1;
    
    if (oppCastles >= CASTLES_TO_WIN)
        insert.val += unitCheck * 4 * 10;
    
    if (ds_list_size(potMoves) == 0)
    {
        ds_list_insert(potMoves, 0, insert);
        return true;
    }
    
    for (var ii = 0; ii < ds_list_size(potMoves); ii++)
    {
        var moveHere = ds_list_find_value(potMoves, ii);
        
        if (verify(moveHere))
        {
            if (insert.val > moveHere.val)
            {
                ds_list_insert(potMoves, ii, insert);
                return true;
            }
        }
    }
    
    ds_list_add(potMoves, insert);
    
    if (ds_list_size(potMoves) > 12)
    {
        var loopCounter = 0;
        
        while (ds_list_size(potMoves) > 12)
        {
            ds_list_delete(potMoves, ds_list_size(potMoves) - 1);
            
            if (loopCounter++ >= 10000)
                break;
        }
    }
    
    return true;
}
