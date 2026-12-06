function scr50_VictoryCheck()
{
    for (var p = 1; p <= 2; p++)
    {
        var numCastles = 0;
        var numUnits = 0;
        
        for (var i = 0; i < GRID_X_NUM; i++)
        {
            for (var j = 0; j < GRID_Y_NUM; j++)
            {
                if (map[i][j].owner == p)
                {
                    if (map[i][j].terrain <= 2)
                        numCastles++;
                    
                    for (var u = 0; u < NUM_UNITS; u++)
                        numUnits += map[i][j].units[u];
                }
            }
        }
        
        if (numCastles < CASTLES_TO_WIN)
            flagCounter[p] = 0;
        
        if (numCastles >= CASTLES_TO_WIN && flagCounter[p] >= TURNS_TO_HOLD_CASTLES && player == p)
        {
            futureState = STATE_END_BATTLE;
            winner = p;
            winStyle = 1;
            return true;
        }
        
        if (numUnits <= 0 && numCastles <= 0)
        {
            futureState = STATE_END_BATTLE;
            
            if (p == 1)
                winner = 2;
            else
                winner = 1;
            
            winStyle = 2;
            return true;
        }
    }
    
    return false;
}
