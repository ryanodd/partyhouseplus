function scr22_Cleanup()
{
    with (o22_Game)
    {
        ds_list_destroy(arena);
        arena = -1;
    }
}
