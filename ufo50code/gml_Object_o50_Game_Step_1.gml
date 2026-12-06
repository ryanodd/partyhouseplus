if (state == STATE_COMBAT)
{
    ds_list_clear(global.g50_AllUnits);
    ds_list_clear(global.g50_UnitsTeam1);
    ds_list_clear(global.g50_UnitsTeam2);
    global.g50_AllUnitsCount = instance_number(o50__Unit);
    global.g50_UnitsTeam1Count = 0;
    global.g50_UnitsTeam2Count = 0;
    
    for (var i = 0; i < global.g50_AllUnitsCount; i++)
    {
        var _unit = instance_find(o50__Unit, i);
        ds_list_add(global.g50_AllUnits, _unit);
        
        if (_unit.team == 1)
        {
            ds_list_add(global.g50_UnitsTeam1, _unit);
            global.g50_UnitsTeam1Count++;
        }
        else
        {
            ds_list_add(global.g50_UnitsTeam2, _unit);
            global.g50_UnitsTeam2Count++;
        }
    }
}
