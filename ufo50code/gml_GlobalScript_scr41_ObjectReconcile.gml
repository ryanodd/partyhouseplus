function scr41_ObjectReconcile()
{
    repeat (2)
    {
        if (is_array(removedObjects))
        {
            for (var i = 0; i < array_length(removedObjects); i++)
            {
                with (o41__Pickup)
                {
                    if (seed == other.removedObjects[i])
                        instance_destroy();
                }
                
                with (o41__PickupCreature)
                {
                    if (seed == other.removedObjects[i])
                        instance_destroy();
                }
                
                with (o41__Item)
                {
                    if (seed == other.removedObjects[i])
                        instance_destroy();
                }
                
                with (o41__WallBreakable)
                {
                    if (seed == other.removedObjects[i])
                        instance_destroy();
                }
                
                with (o41__NPC)
                {
                    if (seed == other.removedObjects[i])
                        instance_destroy();
                }
            }
        }
        
        with (global.mmObj.type)
        {
            if (seed == global.mmObj.seed)
                instance_destroy();
        }
        
        with (global.mmStoreObj[0].type)
        {
            if (seed == global.mmStoreObj[0].seed)
                instance_destroy();
        }
        
        with (global.mmStoreObj[1].type)
        {
            if (seed == global.mmStoreObj[1].seed)
                instance_destroy();
        }
        
        with (o41_Upgrade)
        {
            if (level <= global.mmUpgrades[subType])
            {
                level = global.mmUpgrades[subType] + 1;
                event_user(0);
            }
            
            if (global.mmUpgrades[subType] >= UP_LEVELS[subType])
            {
                var giveBigStar = false;
                
                if (global.mmLevel == LEVEL_MICRO)
                {
                    if (verify(o41_StructLevel))
                    {
                        if (o41_StructLevel.levelPlan)
                            giveBigStar = true;
                    }
                }
                
                if (guaranteed)
                    giveBigStar = true;
                
                if (giveBigStar)
                    instance_create(x, y, o41_StarSmall);
                else
                    instance_create(x, y, o41_StarMicro);
                
                instance_destroy();
            }
        }
        
        with (o41__NPC)
        {
            if (merchant)
            {
                for (var i = 0; i < 3; i++)
                {
                    if (buyObject[i] == o41_Upgrade)
                    {
                        if (buyLevel[i] != (global.mmUpgrades[buySubType[i]] + 1))
                            buyObject[i] = -4;
                    }
                    
                    if (buyObject[i] == o41_ThrowUpgrade)
                    {
                        if (global.mmThrowPower >= 8)
                            buyObject[i] = -4;
                    }
                    
                    if (buyObject[i] == o41_HPUpgrade || buyObject[i] == o41_HPUpgradeHalf)
                    {
                        if (global.mmHPmax >= 10)
                            buyObject[i] = -4;
                    }
                }
                
                if (buyObject[1] == -4 && buyObject[2] != -4)
                {
                    buyObject[1] = buyObject[2];
                    buySprite[1] = buySprite[2];
                    buySubType[1] = buySubType[2];
                    buyLevel[1] = buyLevel[2];
                    buyPrice[1] = buyPrice[2];
                    buyName[1] = buyName[2];
                    buyObject[2] = -4;
                }
            }
        }
        
        with (o41_ThrowUpgrade)
        {
            if (global.mmThrowPower >= 8)
            {
                instance_create(x, y, o41_StarMicro);
                instance_destroy();
            }
        }
        
        with (o41_HPUpgrade)
        {
            if (global.mmHPmax >= 10)
            {
                instance_create(x, y, o41_StarMicro);
                instance_destroy();
            }
        }
        
        with (o41_HPUpgradeHalf)
        {
            if (global.mmHPmax >= 10)
            {
                instance_create(x, y, o41_StarMicro);
                instance_destroy();
            }
        }
        
        with (o41_ItemBlockHalfHeart)
        {
            if (global.mmHPmax >= 10)
            {
                if (global.mmThrowPower < 8)
                    spawnObj = o41_ThrowUpgrade;
                else
                    spawnObj = o41_StarSmall;
            }
        }
        
        if (o41_Game.microInterior)
        {
            with (o41_StructLevel)
            {
                if (!levelPlan)
                {
                    with (o41_StarMicro)
                    {
                        instance_create(x, y, o41_StarSmall);
                        instance_destroy();
                    }
                    
                    with (o41_HPUpgradeHalf)
                    {
                        instance_create(x, y, o41_HPUpgrade);
                        instance_destroy();
                    }
                    
                    with (o41_BigBubble)
                    {
                        instance_create(x, y, o41_StickyBlock);
                        instance_destroy();
                    }
                }
            }
        }
        
        if (o41_Game.microInterior)
        {
            with (o41_StructLevel)
            {
                if (!levelPlan)
                {
                    with (o41_Nomad)
                        instance_destroy();
                    
                    with (o41_HexanBaby)
                    {
                        instance_create(x, y, o41_EnemyHexan);
                        instance_destroy();
                    }
                    
                    with (o41_LampianStatue)
                    {
                        instance_create(x, y, o41_Enemy3Lampian);
                        instance_destroy();
                    }
                }
            }
        }
        
        if (global.mmLevel == LEVEL_MICRO && verify(microLevel))
        {
            if (!microLevel.levelPlan && (microLevel.rewardRoll / 2) != floor(microLevel.rewardRoll / 2))
            {
                with (o41_Upgrade)
                {
                    var block = instance_create(x, y, o41_ItemBlock);
                    
                    with (block)
                        spawnVar = other.subType;
                    
                    instance_destroy();
                }
            }
        }
        
        if (room == global.mmBoss.roomID)
        {
            if (room != rm41_Micro || global.mmBoss.microSeed == scr41_GetMicroSeed(0))
            {
                if (instance_exists(global.mmBoss.type))
                {
                    with (global.mmBoss.type)
                    {
                        hp = global.mmBoss.hp;
                        x = global.mmBoss.xPos;
                        aX = x;
                        y = global.mmBoss.yPos;
                        aY = y;
                        subX = global.mmBoss.subX;
                        subY = global.mmBoss.subY;
                        deltaX = global.mmBoss.deltaX;
                        deltaY = global.mmBoss.deltaY;
                        subFlag = global.mmBoss.subFlag;
                        needsBossUpdate = true;
                        faceDirection = global.mmBoss.faceDirection;
                        timer = global.mmBoss.timer;
                    }
                }
                else
                {
                    var newBoss = instance_create(global.mmBoss.xPos, global.mmBoss.yPos, global.mmBoss.type);
                    
                    with (newBoss)
                    {
                        hp = global.mmBoss.hp;
                        subX = global.mmBoss.subX;
                        subY = global.mmBoss.subY;
                        deltaX = global.mmBoss.deltaX;
                        deltaY = global.mmBoss.deltaY;
                        subFlag = global.mmBoss.subFlag;
                        needsBossUpdate = true;
                        faceDirection = global.mmBoss.faceDirection;
                        timer = global.mmBoss.timer;
                    }
                }
            }
        }
    }
}
