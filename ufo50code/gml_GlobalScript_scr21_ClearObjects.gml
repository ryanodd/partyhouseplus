function scr21_ClearObjects()
{
    with (oJPlat____Floor)
        instance_destroy();
    
    with (o21_Waldorf)
        instance_destroy();
    
    with (o21_Fish)
        instance_destroy();
    
    with (o21_Lighthouse)
        instance_destroy();
    
    with (o21_Puffin)
        instance_destroy();
    
    with (o21_Weathervane)
        instance_destroy();
    
    with (o21_Lookout)
        instance_destroy();
    
    with (o21_Exit)
        instance_destroy();
    
    with (o21_Pig)
        instance_destroy();
    
    with (o21_Squid)
        instance_destroy();
    
    with (o21_BGCloud)
        instance_destroy();
    
    with (o21_Tree)
        instance_destroy();
    
    with (o21_Penguin)
        instance_destroy();
    
    with (o21_Provisions)
        instance_destroy();
    
    with (o21_TreasureChest)
        instance_destroy();
    
    with (o21_Key)
        instance_destroy();
    
    with (o21_Sign)
    {
        if (!meta)
            instance_destroy();
    }
    
    with (o21_FishAppear)
        instance_destroy();
    
    with (o21_SleepingWalrus)
        instance_destroy();
    
    with (o21_SleepPlatform)
        instance_destroy();
    
    with (o21_Shell)
        instance_destroy();
    
    with (o21_ShellBig)
        instance_destroy();
    
    with (o21_FallingShell)
        instance_destroy();
}
