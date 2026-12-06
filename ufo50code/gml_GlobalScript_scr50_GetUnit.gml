function scr50_GetUnit(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
{
    var _unitCount;
    
    if (arg4 == -1)
        _unitCount = global.g50_AllUnitsCount;
    else if (arg4 == 1)
        _unitCount = global.g50_UnitsTeam1Count;
    else
        _unitCount = global.g50_UnitsTeam2Count;
    
    var u;
    
    if (arg6)
        u = irandom(_unitCount - 1);
    else
        u = 0;
    
    var failCount = 0;
    
    while (true)
    {
        failCount++;
        u++;
        
        if (u > (_unitCount - 1))
            u = 0;
        
        var unit;
        
        if (arg4 == -1)
            unit = ds_list_find_value(global.g50_AllUnits, u);
        else if (arg4 == 1)
            unit = ds_list_find_value(global.g50_UnitsTeam1, u);
        else
            unit = ds_list_find_value(global.g50_UnitsTeam2, u);
        
        if (instance_exists(unit))
        {
            if (unit.id != id)
            {
                if (arg7 == 0 || (unit.flightY > -8 && arg7 == 1) || (unit.flightY <= -8 && arg7 == 2))
                {
                    if (collision_rectangle(arg0, arg1, arg2, arg3, unit, 0, 0))
                        return unit;
                }
            }
        }
        
        if (failCount > (_unitCount - 1))
            return -4;
    }
}
