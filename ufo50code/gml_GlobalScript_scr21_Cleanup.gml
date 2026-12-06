function scr21_Cleanup()
{
    with (o21_Camera)
        instance_destroy();
    
    with (o21_Game)
        instance_destroy();
}
