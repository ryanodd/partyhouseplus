function scr35_EnemyAttackSwoop(arg0, arg1, arg2)
{
    static attToX = verify(target) ? (target.x + scrIRandomRange(-6, 6)) : x;
    static attToY = (camera_get_view_y(view_get_camera(0)) + 216) - 64;
    
    if (animState == 0)
    {
        if (animCount > 0)
        {
            animCount -= 1;
        }
        else
        {
            animState += 1;
            attToY = (camera_get_view_y(view_get_camera(0)) + 216) - 64;
            
            if (verify(target))
                attToX = target.x + scrIRandomRange(-6, 6);
            else
                attToX = x;
            
            img += 1;
            animCount = arg0;
        }
    }
    else if (animState == 1)
    {
        x = lerp(x, attToX, 1 - (animCount / arg0));
        y = lerp(y, attToY, 1 - (animCount / arg0));
        z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;
        
        if (animCount > 0)
        {
            animCount -= 1;
        }
        else
        {
            if (soundAttack[attackCurr] != -1)
                scrSfx(soundAttack[attackCurr], soundAttackPri[attackCurr]);
            
            animState += 1;
            img += 1;
            animCount = arg1;
            
            if (arg2 == o35_eAttackVert)
                obj = instance_create(x, y - 32, arg2);
            else
                obj = instance_create(x, y, arg2);
            
            obj.depth = depth - 1;
            obj.attackPow = attackPow;
            obj.attackStam = attackStam;
            
            if (attackObjectSprite[min(attackCurr, array_length(attackObjectSprite) - 1)] != -1)
                obj.sprite_index = attackObjectSprite[min(attackCurr, array_length(attackObjectSprite) - 1)];
            
            return obj;
        }
    }
    else if (animState == 2)
    {
        if (animCount > 0)
        {
            animCount -= 1;
        }
        else
        {
            attackCount = attackCountMax;
            scr35_RetIdle();
            attackCurr = (attackCurr + 1) % attackTypes;
        }
    }
    
    return -4;
}
