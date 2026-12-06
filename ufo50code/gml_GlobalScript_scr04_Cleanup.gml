function scr04_Cleanup()
{
    with (o04_Game)
    {
        if (ds_exists(undoList, ds_type_stack))
        {
            ds_stack_destroy(undoList);
            undoList = -1;
        }
    }
}
