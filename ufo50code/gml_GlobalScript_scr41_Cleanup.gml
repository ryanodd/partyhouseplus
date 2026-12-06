function scr41_Cleanup()
{
    with (o41_Game)
        surface_free(snapshot);
    
    instance_activate_object(o41_Game);
    
    with (o41_Game)
        instance_destroy();
    
    instance_activate_object(o41_StructHeldObject);
    
    with (o41_StructHeldObject)
        instance_destroy();
    
    instance_activate_object(o41_StructBoss);
    
    with (o41_StructBoss)
        instance_destroy();
    
    instance_activate_object(o41_BlackScreenGenerator);
    
    with (o41_BlackScreenGenerator)
        instance_destroy();
}
