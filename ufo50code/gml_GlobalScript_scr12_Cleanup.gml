function scr12_Cleanup()
{
    with (o12_Player)
        instance_destroy();
    
    with (o12__Game)
        instance_destroy();
}
