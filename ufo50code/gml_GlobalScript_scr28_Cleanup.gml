function scr28_Cleanup()
{
    with (o28_Mas)
    {
        if (ds_exists(dsRank, ds_type_grid))
        {
            ds_grid_destroy(dsRank);
            dsRank = -1;
        }
        
        if (ds_exists(dsScore, ds_type_grid))
        {
            ds_grid_destroy(dsScore);
            dsScore = -1;
        }
        
        if (ds_exists(dsScorePrev, ds_type_grid))
        {
            ds_grid_destroy(dsScorePrev);
            dsScorePrev = -1;
        }
    }
}
