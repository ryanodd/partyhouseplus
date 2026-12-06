function scr35_EnemyDecideAttack()
{
    if (attackTypes == 0)
        return 0;
    
    if (state != UnknownEnum.Value_m1 && state != UnknownEnum.Value_m99 && state != UnknownEnum.Value_m2 && state != UnknownEnum.Value_3 && state != UnknownEnum.Value_7 && state != UnknownEnum.Value_8 && stunCount == 0 && hp > 0)
    {
        if (inForeground && attackFromBG[attackCurr] == 2)
        {
            attackCurr = (attackCurr + 1) % attackTypes;
            return 0;
        }
        
        if (!inForeground && attackFromBG[attackCurr] == 0)
        {
            attackCurr = (attackCurr + 1) % attackTypes;
            return 0;
        }
        
        if (attackCount > 0)
        {
            attackCount--;
        }
        else if (instance_exists(target))
        {
            if (abs(x - target.x) > attackRangeMin[attackCurr] && abs(x - target.x) < attackRangeMax[attackCurr])
            {
                if (attackDelay-- <= 0)
                {
                    state = UnknownEnum.Value_3;
                    sprite_index = spriteAttack[attackCurr];
                    img = 0;
                    animCount = 2;
                    attackDelay = scrIRandomRange(attackRangeDelayMin[attackCurr], attackRangeDelayMax[attackCurr]);
                    
                    if (soundWindup[attackCurr] != -1)
                        scrSfx(soundWindup[attackCurr], soundWindupPri[attackCurr]);
                    
                    return 1;
                }
            }
        }
    }
    
    if (state == UnknownEnum.Value_3)
        return 2;
    
    return 0;
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_m2 = -2,
    Value_m1,
    Value_3 = 3,
    Value_7 = 7,
    Value_8
}
