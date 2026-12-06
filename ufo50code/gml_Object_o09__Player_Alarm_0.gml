animFrame += 1;

if (animSpeedSecondary != 0)
{
    animSpeed = animSpeedSecondary;
    animSpeedSecondary = 0;
}

var attackOffY = 8;

if (animState == UnknownEnum.Value_4)
{
    if (animFrame == 1)
        scr09_PlayerHit(0, x, y - attackOffY, 16, true, myPower + 1, 1, false);
}
else if (animState == UnknownEnum.Value_5)
{
    if (animFrame == 1)
        scr09_PlayerHit(0, x, y - attackOffY, 16, true, myPower + 1, 1, false);
}
else if (animState == UnknownEnum.Value_6)
{
    if (animFrame == 1)
    {
        with (o09__Game)
            scrSfx(soundKick, 60);
        
        scr09_PlayerHit(0, x, y - attackOffY, 16, true, myPower + 1, 1, false);
        obj.knockdown = true;
    }
}
else if (animState == UnknownEnum.Value_20)
{
    if (animFrame == 2)
    {
        if (animStart == 61)
        {
            if (sprite_index == s09_pVictor)
                scr09_PlayerHit(1, x, y - attackOffY, 16, true, 8, 6, false);
            else
                scr09_PlayerHit(1, x, y - attackOffY, 16, true, myPower + 2, myPower + 3, false);
            
            obj.knockdown = true;
        }
        else
        {
            scr09_PlayerHit(1, x, y - attackOffY, 16, true, myPower + 1, myPower + 2, false);
            obj.knockdown = true;
        }
    }
}
else if (animState == UnknownEnum.Value_10)
{
    if (animFrame == 1)
    {
        if (itemType != ITEM_CHAINSAW && itemType >= 0 && itemType < 9)
        {
            with (o09__Game)
                scrSfx(soundSwingWeapon[other.itemType], 50);
        }
        
        scr09_PlayerHit(1, x, y - attackOffY, 32, true, myPower + 1, 2, false);
        
        if (itemType == ITEM_CHAINSAW)
            obj.damage = 10;
        
        if (hspd != 0)
            obj.force = 2 + myPower;
        
        obj.isItem = true;
    }
    else if (animFrame == 2)
    {
        animSpeed = 12;
    }
}
else if (animState == UnknownEnum.Value_12)
{
    if (animFrame == 1)
    {
        if (grabbing)
        {
            with (o09__Game)
                scrSfx(soundThrowEnemy, 60);
        }
        else if (carrying)
        {
            with (o09__Game)
                scrSfx(soundThrowObject, 50);
        }
        else if (hasWeapon && itemType == ITEM_MOLOTOV)
        {
            with (o09__Game)
                scrSfx(soundThrowMolotov, 50);
        }
        else if (hasWeapon && itemType == ITEM_KNIFE)
        {
            with (o09__Game)
                scrSfx(soundThrowKnife, 50);
        }
        else if (hasWeapon)
        {
            with (o09__Game)
                scrSfx(soundThrowWeapon, 50);
        }
    }
    else if (animFrame == 2)
    {
        animSpeed = 15;
        throwCharge = -1;
        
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
            
            grabbee.zVel = 5 - (0.5 * myThrow);
            
            if (faceLeft)
            {
                with (grabbee)
                {
                    x = grabber.x + 20;
                    
                    if (place_meeting(x, y, obj_floor))
                        x = grabber.x;
                    
                    faceLeft = false;
                    stunCount = 0;
                }
                
                grabbee.hspeed = -2 - myThrow;
                
                if (grabbee.explodeOnLanding)
                    grabbee.hspeed -= 1;
            }
            else
            {
                with (grabbee)
                {
                    x = grabber.x - 20;
                    
                    if (place_meeting(x, y, obj_floor))
                        x = grabber.x;
                    
                    faceLeft = true;
                    stunCount = 0;
                }
                
                grabbee.hspeed = 2 + myThrow;
                
                if (grabbee.explodeOnLanding)
                    grabbee.hspeed += 1;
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
            if (itemType == ITEM_MOLOTOV)
            {
                if (faceLeft)
                    scr09_DropItem(1, itemType, id, itemHP, x - 16, y, 24, -2, 0, 4, 0.25);
                else
                    scr09_DropItem(1, itemType, id, itemHP, x + 16, y, 24, 2, 0, 4, 0.25);
            }
            else if (itemType == ITEM_KNIFE)
            {
                if (faceLeft)
                    scr09_DropItem(1, itemType, id, itemHP, x - 16, y, 24, -5, 0, 0, 0);
                else
                    scr09_DropItem(1, itemType, id, itemHP, x + 16, y, 24, 5, 0, 0, 0);
            }
            else if (faceLeft)
            {
                scr09_DropItem(1, itemType, id, itemHP, x - 16, y, 24, -5, 0, 1, 0.1);
            }
            else
            {
                scr09_DropItem(1, itemType, id, itemHP, x + 16, y, 24, 5, 0, 1, 0.1);
            }
            
            hasWeapon = false;
            itemType = -1;
        }
    }
}

if ((animStart + animFrame) > animEnd)
{
    animFrame = 0;
    
    if (animSpeed > 0)
    {
        if (animState == UnknownEnum.Value_4)
        {
            if (grabbing)
            {
                scr09_SetAnim(UnknownEnum.Value_11, 23, 23, -1);
            }
            else
            {
                scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
                
                if (hitConfirm)
                    combo += 1;
            }
        }
        else if (animState == UnknownEnum.Value_5)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
            
            if (hitConfirm)
                combo += 1;
        }
        else if (animState == UnknownEnum.Value_6)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
            
            if (hitConfirm)
                combo += 1;
        }
        else if (animState == UnknownEnum.Value_20)
        {
            zVel = 0;
            scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
            hspd = 0;
            floorCount = landTime * 4;
        }
        else if (animState == UnknownEnum.Value_10)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
        }
        else if (animState == UnknownEnum.Value_12)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
        }
        else if (animState == UnknownEnum.Value_13)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
        }
        else if (animState == UnknownEnum.Value_11)
        {
            scr09_SetAnim(UnknownEnum.Value_11, 23, 23, -1);
        }
        else if (animState == UnknownEnum.Value_22)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 53, 53, -1);
        }
    }
}

alarm[0] = animSpeed;

enum UnknownEnum
{
    Value_0,
    Value_4 = 4,
    Value_5,
    Value_6,
    Value_9 = 9,
    Value_10,
    Value_11,
    Value_12,
    Value_13,
    Value_15 = 15,
    Value_20 = 20,
    Value_22 = 22
}
