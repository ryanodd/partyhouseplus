if (!instance_exists(o09__Game))
    exit;

if (id == other.lastHitBy)
    exit;

other.lastHitBy = id;

if (inAir && other.animState == UnknownEnum.Value_16)
    exit;

if (!scr09_CheckYAxis(y, other.y))
    exit;

if (other.sprite_index == s09_eGruntEat)
{
    with (other)
    {
        sprite_index = spriteOrig;
        scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
        moveCount = 60;
        state = 5;
    }
}

other.alarm[1] = -1;

if ((other.animState == UnknownEnum.Value_0 || other.animState == UnknownEnum.Value_2 || other.animState == UnknownEnum.Value_21 || other.animState == UnknownEnum.Value_4) && (other.canBlock || other.isHeavy) && other.blockCount > 0 && damage < 5)
{
    var _face = 1;
    
    if (other.x > x)
        _face = -1;
    
    if (!hit)
    {
        scr09_HitSound(5);
        
        if (damage > 0)
            other.blockCount -= damage;
        else
            other.blockCount -= 1;
        
        var _x = other.x + (8 * _face) + randSpace(4);
        var _y = (other.y - 24) + randSpace(4);
        var _fx = scrFX(s09_fxGuard, 1/3, _x, _y);
        _fx.flickerMode = true;
    }
    
    if (other.alarm[1] < 0)
        other.alarm[1] = 240;
    
    with (other)
    {
        scr09_SetAnim(UnknownEnum.Value_21, 30, 30, -1);
        moveCount = 40;
        state = 600;
    }
    
    if (_face == -1)
        other.faceLeft = true;
    else
        other.faceLeft = false;
    
    other.hspeed = -_face;
    
    if (knockdown)
        other.hspeed *= 2;
    
    hit = true;
}
else if (other.animState != UnknownEnum.Value_15 && other.animState != UnknownEnum.Value_16 && other.isHeavy && knockdown)
{
    var _face = 1;
    
    if (other.x > x)
        _face = -1;
    
    if (!hit)
    {
        scr09_HitSound(5);
        other.blockCount = other.blockCountMax;
        var _x = other.x + (16 * _face) + randSpace(4);
        var _y = (other.y - 24) + randSpace(4);
        var _fx = scrFX(s09_fxGuard, 1/3, _x, _y);
        _fx.flickerMode = true;
    }
    
    if (other.alarm[1] < 0)
        other.alarm[1] = 240;
    
    with (other)
    {
        scr09_SetAnim(UnknownEnum.Value_21, 30, 30, -1);
        moveCount = 40;
        state = 600;
        stunCount = 0;
    }
    
    if (_face == -1)
        other.faceLeft = true;
    else
        other.faceLeft = false;
    
    other.hspeed = -_face * 2;
    hit = true;
}
else if (other.animState != UnknownEnum.Value_13 && other.animState != UnknownEnum.Value_15 && other.animState != UnknownEnum.Value_20 && other.hp > 0)
{
    if (instance_exists(ownerID))
    {
        if (ownerID.sprite_index == s09_pCat && (ownerID.animState == UnknownEnum.Value_8 || ownerID.animState == UnknownEnum.Value_20))
        {
            with (ownerID)
                jumpAgainCount = jumpAgainCountMax;
        }
        
        if ((other.z < 3 && other.zVel >= 0) || ownerID.animState == UnknownEnum.Value_8)
        {
            if (isItem)
            {
                with (ownerID)
                {
                    itemHP -= 1;
                    
                    if (itemHP < 1)
                    {
                        if (faceLeft)
                            scr09_DropItem(1, itemType, id, itemHP, x, y, 32, 3, 0, 3, 0.1);
                        else
                            scr09_DropItem(1, itemType, id, itemHP, x, y, 32, -3, 0, 3, 0.1);
                        
                        obj.hp = 0;
                        obj.floorCount = obj.floorCountDead;
                        obj.alarm[11] = obj.blinkTime;
                        hasWeapon = false;
                        itemType = -1;
                    }
                }
                
                if (damage < 10)
                    instance_destroy();
            }
            
            other.hp -= damage;
            
            if (other.grabbed && instance_exists(ownerID))
            {
                with (other.grabber)
                {
                    grabbing = false;
                    grabbee = -4;
                    grabCount = 0;
                }
                
                with (other)
                {
                    grabbed = false;
                    grabber = -4;
                }
                
                knockdown = true;
            }
            else
            {
                with (other)
                {
                    speed = 0;
                    z = 0;
                    zVel = 0;
                    image_index = 0;
                    image_speed = 0.5;
                    scr09_SetAnim(UnknownEnum.Value_13, 13, 14, 5);
                    stunCount = 40;
                }
                
                if (other.type == ENEMY_NORMAL && other.hasHead && knockdown && instance_exists(ownerID))
                {
                    if (rand(1, 3) == 1)
                    {
                        with (o09__Game)
                            scrSfx(soundLoseHead, 60);
                        
                        scr09_DropItem(1, 3, other.id, -1, x, y, 32, rand(1, 3) / rand(1, 10), 0, rand(3, 4), 0.2);
                        
                        if (ownerID.x < other.x)
                            obj.hspeed *= 1;
                        
                        other.hasHead = false;
                        other.sprite_index = s09_eGruntNoHead;
                    }
                }
            }
            
            if (other.hp < 1)
            {
                knockdown = true;
                
                if (other.type == ENEMY_KNIFER)
                {
                    scr09_DropItem(1, 4, other.id, -1, x, y, 32, rand(1, 3) / rand(1, 10), 0, 3, 0.2);
                    
                    if (ownerID.x > other.x)
                        obj.hspeed *= -1;
                    
                    obj.bounceSound = 2;
                }
            }
            else if (other.isHeavy)
            {
                knockdown = false;
            }
            
            if (knockdown)
            {
                if (other.planted)
                {
                    with (other)
                    {
                        if (hp < 1)
                        {
                            scr09_SetAnim(UnknownEnum.Value_16, 18, 18, -1);
                            stunCount = 0;
                            floorCount = floorCountDead;
                            alarm[11] = blinkTime;
                        }
                    }
                }
                else
                {
                    if (o09__Game.hitStopCount == 0)
                    {
                        o09__Game.hitStopCount = o09__Game.hitStopCountMax;
                        scrFFrame(8);
                    }
                    
                    if (!faceLeft)
                        other.hspeed = force;
                    else
                        other.hspeed = force * -1;
                    
                    other.hp -= 3;
                    
                    with (other)
                    {
                        event_user(3);
                        
                        if (type == ENEMY_SHOTTY)
                            event_user(10);
                    }
                }
            }
            
            with (other)
                event_user(5);
            
            with (ownerID)
            {
                hitConfirm = true;
                comboCount = comboCountMax;
            }
            
            if (other.hp < 1 && other.type != other.ENEMY_BOMBER && damage > 5)
            {
                with (o09__Game)
                    scrSfx(soundGibbed, 60, false, false);
                
                with (other)
                {
                    event_user(0);
                    destroyMe = true;
                }
            }
            else
            {
                scr09_HitSound(0);
            }
            
            hit = true;
        }
    }
}

if (hit)
{
    with (ownerID)
    {
        if (superJoyEnabled)
        {
            hp -= 5;
            
            if (hp < 1)
                hp = 1;
            
            superJoyEnabled = false;
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_2 = 2,
    Value_4 = 4,
    Value_8 = 8,
    Value_9,
    Value_13 = 13,
    Value_15 = 15,
    Value_16,
    Value_20 = 20,
    Value_21
}
