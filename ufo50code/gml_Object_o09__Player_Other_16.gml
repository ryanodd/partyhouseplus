if (grabbing)
{
    if (!instance_exists(grabbee))
    {
        grabbing = false;
        exit;
    }
    
    with (grabbee)
    {
        scr09_SetAnim(UnknownEnum.Value_15, 17, 17, -1);
        floorCount = 30;
        stunCount = 0;
    }
    
    grabbee.zVel = 5;
    
    if (faceLeft)
    {
        with (grabbee)
        {
            faceLeft = false;
            stunCount = 0;
        }
        
        grabbee.hspeed = -2;
    }
    else
    {
        with (grabbee)
        {
            faceLeft = true;
            stunCount = 0;
        }
        
        grabbee.hspeed = 2;
    }
    
    if (instance_exists(grabbee))
    {
        with (grabbee)
        {
            grabbed = false;
            grabber = -4;
        }
        
        grabbee.y = y;
        grabbee = -4;
    }
    
    grabbing = false;
}
else if (carrying)
{
    if (faceLeft)
        scr09_DropItem(0, itemType, id, itemHP, x, y, 48, -5, 0, 0, 0.25);
    else
        scr09_DropItem(0, itemType, id, itemHP, x, y, 48, 5, 0, 0, 0.25);
    
    carrying = false;
    itemType = -1;
}
else if (hasWeapon)
{
    if (faceLeft)
        scr09_DropItem(1, itemType, id, itemHP, x - 16, y, 24, -5, 0, 1, 0.25);
    else
        scr09_DropItem(1, itemType, id, itemHP, x + 16, y, 24, 5, 0, 1, 0.25);
    
    hasWeapon = false;
    itemType = -1;
}

enum UnknownEnum
{
    Value_15 = 15
}
