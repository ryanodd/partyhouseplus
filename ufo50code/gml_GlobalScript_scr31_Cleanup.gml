function scr31_Cleanup()
{
    with (o31_TrainMas)
    {
        if (ds_exists(dsSpawn, ds_type_list))
        {
            ds_list_destroy(dsSpawn);
            dsSpawn = -1;
        }
    }
}
