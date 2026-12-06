function scr30_Cleanup()
{
    with (o30_Game)
    {
        if (ds_exists(threatPool, ds_type_list))
        {
            ds_list_destroy(threatPool);
            threatPool = -1;
        }
    }
    
    with (o30_Hologram)
    {
        if (ds_exists(cmdList, ds_type_list))
        {
            ds_list_destroy(cmdList);
            cmdList = -1;
        }
    }
}
