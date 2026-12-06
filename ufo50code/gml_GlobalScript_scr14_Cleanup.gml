function scr14_Cleanup()
{
    with (o14_Game)
    {
        if (ds_exists(generalPool, ds_type_list))
        {
            ds_list_destroy(generalPool);
            generalPool = -1;
        }
        
        if (ds_exists(quibbles, ds_type_list))
        {
            ds_list_destroy(quibbles);
            quibbles = -1;
        }
        
        if (ds_exists(quibbleDeck, ds_type_list))
        {
            ds_list_destroy(quibbleDeck);
            quibbleDeck = -1;
        }
    }
}
