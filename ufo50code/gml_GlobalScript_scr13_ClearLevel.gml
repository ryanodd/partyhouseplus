function scr13_ClearLevel()
{
    with (o13__Character)
        instance_destroy();
    
    with (o13_Cow)
        instance_destroy();
    
    with (o13__Pickup)
        instance_destroy();
    
    with (o13__Thrown)
        instance_destroy();
    
    with (o13__Collectable)
        instance_destroy();
    
    with (o13_Ladder)
        instance_destroy();
    
    with (o13_WheelsLeft)
        instance_destroy();
    
    with (o13_WheelsRight)
        instance_destroy();
    
    with (oJPlat____Floor)
        instance_destroy();
    
    with (o13_GearBG)
        instance_destroy();
    
    with (o13_SwitchWall)
        instance_destroy();
    
    with (o13_Gear)
        instance_destroy();
    
    with (o13_DeadCharacter)
        instance_destroy();
    
    with (o13_Horse)
        instance_destroy();
    
    with (o13_ForceTurnaround)
        instance_destroy();
    
    with (o13_ForceLeft)
        instance_destroy();
    
    with (o13_ForceRight)
        instance_destroy();
    
    with (o13_CapturedBrand)
        instance_destroy();
    
    with (o13_Town)
        instance_destroy();
    
    with (o13_Alerter)
        instance_destroy();
    
    tile_layer_delete(BG_DEPTH_2);
    tile_layer_delete(BG_DEPTH_1);
}
