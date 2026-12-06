function scr10_Cleanup()
{
    with (o10_Game)
    {
        if (ds_exists(dialog_queue, ds_type_queue))
            ds_queue_destroy(dialog_queue);
        
        dialog_queue = -1;
        
        if (ds_exists(proximity_list, ds_type_list))
            ds_list_destroy(proximity_list);
        
        proximity_list = -1;
    }
    
    instance_activate_object(o10_Player);
    instance_activate_object(o10__Item);
    instance_activate_object(o10_Game);
    
    with (o10_Player)
        instance_destroy();
    
    with (o10__Item)
        instance_destroy();
    
    with (o10_Game)
        instance_destroy();
}
