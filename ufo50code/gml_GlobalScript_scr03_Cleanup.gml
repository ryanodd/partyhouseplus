function scr03_Cleanup()
{
    with (o03_BonMas)
    {
        if (ds_exists(spawnList, ds_type_list))
        {
            ds_list_destroy(spawnList);
            spawnList = -1;
        }
    }
}
