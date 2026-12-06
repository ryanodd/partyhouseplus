function scr41_Unfreeze()
{
    with (o41__PickupCreature)
    {
        if (object_index != o41_Max)
        {
            disableMovement = false;
            CARRIES_PASSENGERS = true;
            image_speed = oldImageSpeed;
        }
    }
    
    with (o41__MovingPlatform)
    {
        disableMovement = false;
        CARRIES_PASSENGERS = true;
        image_speed = oldImageSpeed;
    }
    
    with (o41__Pickup)
        disableMovement = false;
    
    with (o41__Projectile)
        disableMovement = false;
    
    with (o41_AcidDripper)
        disableMovement = false;
    
    with (o41_BlockDropper)
        disableMovement = false;
    
    with (o41_AcidDrop)
        disableMovement = false;
    
    with (o41__Thrown)
    {
        image_speed = 0.3;
        disableMovement = false;
    }
    
    with (o41__Item)
        disableMovement = false;
    
    with (o41_GearFaceHead)
        disableMovement = false;
    
    with (o41_GuardTower)
        disableMovement = false;
    
    with (o41_WallShooter)
        disableMovement = false;
    
    with (o41_DustSpeck)
        speed = oldSpeed;
}
