function scr18_Cleanup()
{
    with (o18__Game)
    {
        if (ds_exists(undoList, ds_type_list))
        {
            ds_list_destroy(undoList);
            undoList = -1;
        }
    }
}
