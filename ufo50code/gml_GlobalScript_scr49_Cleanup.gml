function scr49_Cleanup()
{
    with (o49_Game)
    {
        if (ds_exists(levelList, ds_type_list))
        {
            ds_list_destroy(levelList);
            levelList = -1;
        }
    }
}
