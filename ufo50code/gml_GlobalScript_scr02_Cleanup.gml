function scr02_Cleanup()
{
    with (o02_Game)
    {
        if (ds_exists(promotedUnits[RED], ds_type_list))
            ds_list_destroy(promotedUnits[RED]);
        
        promotedUnits[RED] = -1;
        
        if (ds_exists(promotedUnits[RED], ds_type_list))
            ds_list_destroy(promotedUnits[BLUE]);
        
        promotedUnits[BLUE] = -1;
        
        if (ds_exists(unitPool[RED], ds_type_list))
            ds_list_destroy(unitPool[RED]);
        
        unitPool[RED] = -1;
        
        if (ds_exists(unitPool[BLUE], ds_type_list))
            ds_list_destroy(unitPool[BLUE]);
        
        unitPool[BLUE] = -1;
    }
}
