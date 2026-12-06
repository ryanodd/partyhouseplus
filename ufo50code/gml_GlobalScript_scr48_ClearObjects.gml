function scr48_ClearObjects()
{
    with (o48_Struct)
        instance_destroy();
    
    with (o48_Spaceman)
        instance_destroy();
    
    with (o48__Enemy)
        instance_destroy();
    
    with (o48__Friendly)
        instance_destroy();
    
    with (o48__Projectile)
        instance_destroy();
    
    with (o48__Drop)
        instance_destroy();
    
    with (o48__Pickup)
        instance_destroy();
    
    with (o48__Obstacle)
        instance_destroy();
    
    with (oJTopDown_Wall)
        instance_destroy();
    
    with (oJTopDown__Object)
        instance_destroy();
    
    with (o48_Shell)
        instance_destroy();
    
    with (o48_ShellOverlap)
        instance_destroy();
    
    with (o48_CrystalShards)
        instance_destroy();
    
    with (o48_Explosion)
        instance_destroy();
    
    with (o48_Hazard)
        instance_destroy();
    
    with (o48_Hole)
        instance_destroy();
    
    with (o48_HoleNotObstacle)
        instance_destroy();
    
    with (o48_LogVertical)
        instance_destroy();
    
    with (o48_LogVerticalObstacle)
        instance_destroy();
    
    with (o48_LogVerticalSidewall)
        instance_destroy();
    
    tile_layer_delete(BG_DEPTH);
}
