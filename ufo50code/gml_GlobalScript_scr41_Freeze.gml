function scr41_Freeze()
{
    with (o41__PickupCreature)
    {
        if (object_index != o41_Max)
        {
            disableMovement = true;
            CARRIES_PASSENGERS = false;
            
            if (image_speed != 0)
                oldImageSpeed = image_speed;
            
            image_speed = 0;
        }
    }
    
    with (o41__MovingPlatform)
    {
        disableMovement = true;
        CARRIES_PASSENGERS = false;
        
        if (image_speed != 0)
            oldImageSpeed = image_speed;
        
        image_speed = 0;
    }
    
    with (o41__Pickup)
        disableMovement = true;
    
    with (o41__Projectile)
        disableMovement = true;
    
    with (o41_AcidDripper)
        disableMovement = true;
    
    with (o41_BlockDropper)
        disableMovement = true;
    
    with (o41_AcidDrop)
        disableMovement = true;
    
    with (o41__Thrown)
    {
        image_speed = 0;
        disableMovement = true;
    }
    
    with (o41__Item)
        disableMovement = true;
    
    with (o41_GearFaceHead)
        disableMovement = true;
    
    with (o41_GuardTower)
        disableMovement = true;
    
    with (o41_WallShooter)
        disableMovement = true;
    
    with (o41_DustSpeck)
        speed = 0;
}
