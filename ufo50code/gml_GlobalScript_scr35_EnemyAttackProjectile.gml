function scr35_EnemyAttackProjectile(arg0, arg1, arg2)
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
            img += 1;
            animCount = arg1;
            
            if (isSilenced <= 0)
            {
                obj = instance_create(x, y - 32, arg2);
                obj.depth = depth - 3;
                obj.inForeground = inForeground;
                
                if (global.canDoShaders && !inForeground)
                    obj.image_blend = c_ltgray;
                
                if (attackObjectSprite[min(attackCurr, array_length(attackObjectSprite) - 1)] != -1)
                    obj.sprite_index = attackObjectSprite[min(attackCurr, array_length(attackObjectSprite) - 1)];
                
                return obj;
            }
            else
            {
                scrTextPopup(x, y, scrStringFormat("{}!", scrString("status_silence")), 60);
                isSilenced -= 1;
                return -4;
            }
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
