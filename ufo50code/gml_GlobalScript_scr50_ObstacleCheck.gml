function scr50_ObstacleCheck(arg0, arg1, arg2, arg3, arg4, arg5)
{
    if (arg0 < (o50_Game.COMBAT_LEFT + o50_Game.terrainX))
        return true;
    
    if (arg1 < o50_Game.COMBAT_TOP)
        return true;
    
    if ((arg2 - 1) > (o50_Game.COMBAT_RIGHT + o50_Game.terrainX))
        return true;
    
    if ((arg3 - 1) > o50_Game.COMBAT_BOTTOM)
        return true;
    
    if (arg4)
        return false;
    
    if (!instance_exists(o50_Game))
        return false;
    
    var cellX = scr50_GetCellX(ceil(((arg0 + arg2) - 1) / 2));
    var cellY = scr50_GetCellY(arg1);
    
    if (arg5)
    {
        if (mp_grid_get_cell(o50_Game.flightGrid, cellX, cellY) == -1)
            return true;
        
        if (scr50_GetUnit(arg0, arg1, arg2, arg3, -1, -1, false, 2))
            return true;
        else
            return false;
    }
    else
    {
        if (collision_rectangle(arg0, arg1, arg2, arg3, o50__Unit, 0, 1))
            return true;
        
        if (collision_rectangle(arg0, arg1, arg2, arg3, o50__SideHigh, 0, 1))
            return true;
        
        if (collision_rectangle(arg0, arg1, arg2, arg3, o50__ObstacleNoPlat, 0, 1))
            return true;
        else if (mp_grid_get_cell(o50_Game.mapGrid, cellX, cellY) == -1)
            return true;
        else
            return false;
    }
}
