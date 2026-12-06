function scr19_Cleanup()
{
    if (ds_exists(global.g19_dsItem, ds_type_grid))
        ds_grid_destroy(global.g19_dsItem);
    
    global.g19_dsItem = -1;
}
