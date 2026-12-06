function scr50_Cleanup()
{
    with (o50_Game)
    {
        if (ds_exists(mapGrid, ds_type_map))
        {
            mp_grid_destroy(mapGrid);
            mapGrid = -1;
        }
        
        if (ds_exists(pathGrid, ds_type_map))
        {
            mp_grid_destroy(pathGrid);
            pathGrid = -1;
        }
        
        if (ds_exists(flightGrid, ds_type_map))
        {
            mp_grid_destroy(flightGrid);
            flightGrid = -1;
        }
        
        if (ds_exists(potMoves, ds_type_list))
        {
            ds_list_destroy(potMoves);
            potMoves = -1;
        }
        
        if (ds_exists(potBuys, ds_type_list))
        {
            ds_list_destroy(potBuys);
            potBuys = -1;
        }
        
        if (ds_exists(global.g50_AllUnits, ds_type_list))
        {
            ds_list_destroy(global.g50_AllUnits);
            potMoves = -1;
        }
        
        if (ds_exists(global.g50_UnitsTeam1, ds_type_list))
        {
            ds_list_destroy(global.g50_UnitsTeam1);
            potBuys = -1;
        }
        
        if (ds_exists(global.g50_UnitsTeam2, ds_type_list))
        {
            ds_list_destroy(global.g50_UnitsTeam2);
            potBuys = -1;
        }
    }
}
