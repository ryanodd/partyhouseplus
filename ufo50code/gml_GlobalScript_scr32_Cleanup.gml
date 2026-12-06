function scr32_Cleanup()
{
    with (o32_Mas)
    {
        if (ds_exists(eventList, ds_type_list))
        {
            ds_list_destroy(eventList);
            eventList = -1;
        }
        
        if (ds_exists(ds_delivery_log, ds_type_list))
        {
            ds_list_destroy(ds_delivery_log);
            ds_delivery_log = -1;
        }
        
        if (ds_exists(ds_region_spawner, ds_type_grid))
        {
            ds_grid_destroy(ds_region_spawner);
            ds_region_spawner = -1;
        }
        
        if (ds_exists(ds_region_slimeshade, ds_type_grid))
        {
            ds_grid_destroy(ds_region_slimeshade);
            ds_region_slimeshade = -1;
        }
        
        if (ds_exists(ds_checkpoint_distance, ds_type_grid))
        {
            ds_grid_destroy(ds_checkpoint_distance);
            ds_checkpoint_distance = -1;
        }
    }
}
