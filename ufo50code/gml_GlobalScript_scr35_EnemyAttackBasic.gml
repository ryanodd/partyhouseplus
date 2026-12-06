function scr35_EnemyAttackBasic(arg0, arg1, arg2)
{
    if (animState == 0)
    {
        if (animCount > 0)
        {
            animCount -= 1;
        }
        else
        {
            animState += 1;
            img += 1;
            animCount = arg0;
        }
    }
    else if (animState == 1)
    {
        if (animCount > 0)
        {
            animCount -= 1;
        }
        else
        {
            if (soundAttack[attackCurr] != -1)
                scrSfx(soundAttack[attackCurr], soundAttackPri[attackCurr]);
            
            animState += 1;
            img = 2;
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
        if (animCount < (arg1 - 5))
            img = min(img + 1, sprite_get_number(sprite_index) - 1);
        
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
