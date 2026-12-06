function scr35_EnemyStep(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
{
    if (state == UnknownEnum.Value_m99)
        return -4;
    
    var _ret = -4;
    var _skip = false;
    
    with (o35_Player)
    {
        if (state == UnknownEnum.Value_m1)
            _skip = true;
    }
    
    if (state != UnknownEnum.Value_7 && state != UnknownEnum.Value_8)
    {
        if (inForeground)
            depth = (10 - (mask_index == s35_eBoxSmall)) + ((moveCount + x) % 2);
        else
            depth = 20 + (mask_index == s35_eBoxSmall);
    }
    
    if (!_skip)
    {
        if (stunCount > 0 && ((floor(isSlowed) % 2) == 0 || isSlowed == 0))
            stunCount = max(stunCount - 1, 0);
        
        if (state != UnknownEnum.Value_7 && state != UnknownEnum.Value_8)
            jumpInTime = max(jumpInTime - 1, 0);
    }
    else
    {
        return _ret;
    }
    
    switch (state)
    {
        case UnknownEnum.Value_0:
            if (arg0 == true)
                break;
            
            sprite_index = spriteIdle;
            
            if (moveCount < 40)
                timeToReact = false;
            
            if (moveCount-- <= 0)
            {
                moveCount = 200;
                state = scrChoose(UnknownEnum.Value_1, UnknownEnum.Value_2);
            }
            
            break;
        
        case UnknownEnum.Value_1:
        case UnknownEnum.Value_2:
            if (arg1 == true)
                break;
            
            sprite_index = spriteIdle;
            
            if ((floor(isSlowed) % 2) == 0 || isSlowed == 0)
                scr35_EnemyMove(moveKind);
            
            break;
        
        case UnknownEnum.Value_3:
            if (arg2 == true)
                break;
            
            if (target == -4)
            {
                scr35_RetIdle();
                break;
            }
            
            if (((floor(isSlowed) % 2) == 0 || isSlowed == 0) && attackTypes > 0)
            {
                var _hit = script_execute(attackKind[attackCurr], attackWindup[attackCurr], attackRecovery[attackCurr], attackObject[attackCurr]);
                
                if (_hit != -4)
                {
                    _hit.attackPow = attackPow;
                    _hit.attackStam = attackStam;
                    scr35_EnemyGetAttackTraits(_hit);
                    _ret = _hit;
                }
            }
            
            break;
        
        case UnknownEnum.Value_4:
            if (arg3 == true)
                break;
            
            if (animCount > 0)
            {
                animCount -= 1;
            }
            else if (stunCount > 0)
            {
                state = UnknownEnum.Value_5;
                img = 3;
                animCount = 30;
            }
            else
            {
                timeToReact = true;
                scr35_RetIdle();
            }
            
            break;
        
        case UnknownEnum.Value_5:
            if (arg4 == true)
                break;
            
            if (animCount-- <= 0)
            {
                timeToReact = true;
                scr35_RetIdle();
            }
            
            if (isFrozen)
            {
                sprite_index = spriteHurt;
                img = 4;
            }
            
            break;
        
        case UnknownEnum.Value_6:
            if (arg5 == true)
                break;
            
            sprite_index = spriteBlock;
            
            if (moveKind == 7)
            {
                moveCount = 230;
                visible = true;
            }
            
            if (animCount-- <= 0)
                scr35_RetIdle();
            
            break;
        
        case UnknownEnum.Value_7:
            if (arg6 == true)
                break;
            
            jumpInTime = max(jumpInTime, 240);
            sprite_index = spriteIdle;
            z += lengthdir_x(1, 180 * (1 - (animCount / 30)));
            y = lerp((camera_get_view_y(view_get_camera(0)) + 216) - 80 - z, (camera_get_view_y(view_get_camera(0)) + 216) - 64 - z, 1 - (animCount / 30));
            
            if (animCount < 15)
                depth = 10 - (mask_index == s35_eBoxSmall);
            
            if (animCount-- <= 0)
            {
                if (!isFlying)
                    z = 0;
                
                inForeground = true;
                scr35_RetIdle();
            }
            
            break;
        
        case UnknownEnum.Value_8:
            if (arg7 == true)
                break;
            
            jumpInTime = max(jumpInTime, 60);
            sprite_index = spriteIdle;
            z += lengthdir_x(1, 180 * (1 - (animCount / 30)));
            y = lerp((camera_get_view_y(view_get_camera(0)) + 216) - 64 - z, (camera_get_view_y(view_get_camera(0)) + 216) - 80 - z, 1 - (animCount / 30));
            
            if (animCount < 15)
                depth = 20 + (mask_index == s35_eBoxSmall);
            
            if (animCount-- <= 0)
            {
                if (!isFlying)
                    z = 0;
                
                inForeground = false;
                scr35_RetIdle();
            }
            
            break;
        
        case UnknownEnum.Value_9:
            if ((animCount % 4) == 0)
            {
                with (instance_create(x, y, oFX_TimedSprite))
                {
                    sprite_index = other.sprite_index;
                    image_index = other.image_index;
                    image_speed = 0;
                    depth = other.depth + 1;
                    matte = global.palette[4];
                }
            }
            
            x -= (dodgeDir * 4);
            
            if (animCount-- <= 0)
                scr35_RetIdle();
            
            break;
        
        case UnknownEnum.Value_m99:
            sprite_index = spriteDie;
            mySpritePrev = sprite_index;
            attackCount = 999;
            break;
    }
    
    if (mySpritePrev != sprite_index)
    {
        mySpriteWidth = sprite_get_width(sprite_index);
        mySpriteHeight = sprite_get_width(sprite_index);
    }
    
    mySpritePrev = sprite_index;
    return _ret;
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_m1 = -1,
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9
}
