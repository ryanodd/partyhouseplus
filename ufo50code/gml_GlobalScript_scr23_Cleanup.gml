function scr23_Cleanup()
{
    with (o23_Mas)
    {
        if (ds_exists(dsScore, ds_type_grid))
        {
            ds_grid_destroy(dsScore);
            dsScore = -1;
        }
    }
    
    with (o23_DM)
    {
        if (surface_exists(surf))
        {
            surface_free(surf);
            surf = -1;
        }
    }
}
