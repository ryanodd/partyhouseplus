function scr07_Cleanup()
{
    with (o07__Game)
    {
        if (ds_exists(areaGrid, ds_type_grid))
            ds_grid_destroy(areaGrid);
        
        areaGrid = -1;
        
        if (ds_exists(areaInterest1, ds_type_grid))
            ds_grid_destroy(areaInterest1);
        
        if (ds_exists(areaInterest2, ds_type_grid))
            ds_grid_destroy(areaInterest2);
        
        if (ds_exists(areaInterest3, ds_type_grid))
            ds_grid_destroy(areaInterest3);
        
        if (ds_exists(areaInterest4, ds_type_grid))
            ds_grid_destroy(areaInterest4);
        
        if (ds_exists(areaInterestMap, ds_type_map))
            ds_map_destroy(areaInterestMap);
        
        areaInterest1 = -1;
        areaInterest2 = -1;
        areaInterest3 = -1;
        areaInterest4 = -1;
        areaInterestMap = -1;
        
        if (ds_exists(doorGrid1, ds_type_grid))
            ds_grid_destroy(doorGrid1);
        
        if (ds_exists(doorGrid2, ds_type_grid))
            ds_grid_destroy(doorGrid2);
        
        if (ds_exists(doorGrid3, ds_type_grid))
            ds_grid_destroy(doorGrid3);
        
        if (ds_exists(doorGrid4, ds_type_grid))
            ds_grid_destroy(doorGrid4);
        
        if (ds_exists(doorGridMap, ds_type_map))
            ds_map_destroy(doorGridMap);
        
        doorGrid1 = -1;
        doorGrid2 = -1;
        doorGrid3 = -1;
        doorGrid4 = -1;
        doorGridMap = -1;
        
        if (ds_exists(upgradeCollected, ds_type_list))
            ds_list_destroy(upgradeCollected);
        
        upgradeCollected = -1;
        instance_destroy();
    }
}
