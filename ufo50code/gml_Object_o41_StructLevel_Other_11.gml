if (!verify(o41_Game))
    exit;

var xStart = 0;
var roomWidth = 0;

for (var i = 0; i < numSubLevels; i++)
    roomWidth += (subLevelWidth[i] * 16);

room_width = roomWidth;
var SUB_LEVEL_HEIGHT = 20;

for (var i = 0; i < numSubLevels; i++)
{
    var s = sub[i];
    
    for (var j = 0; j < (subLevelWidth[i] * SUB_LEVEL_HEIGHT); j++)
    {
        var obj = string_char_at(s.map, j + 1);
        var xCol = j - (floor(j / subLevelWidth[i]) * subLevelWidth[i]);
        var xPos = xStart + (xCol * 16);
        var yRow = floor(j / subLevelWidth[i]);
        var yPos = (yRow * 16) + 160;
        
        if (s.specialObj && obj == "%")
            instance_create(xPos, yPos, s.specialObj);
        
        if (s.specialObj2 && obj == "&")
            instance_create(xPos, yPos, s.specialObj2);
        
        if (s.specialObj3 && obj == "^")
            instance_create(xPos, yPos, s.specialObj3);
        
        if (obj == "@")
            instance_create(xPos, yPos, o41_Block16);
        
        if (obj == "O")
        {
            if (!collision_rectangle(xPos, yPos, xPos + 15, yPos + 15, o41_BlockBig, false, true))
            {
                var block = instance_create(xPos, yPos, o41_BlockBig);
                
                if (o41_Game.microInterior)
                {
                    with (block)
                        hp *= 2;
                }
            }
        }
        
        if (obj == "Q")
        {
            if (!collision_rectangle(xPos, yPos, xPos + 15, yPos + 15, o41_BlockBigInvincible, false, true))
                instance_create(xPos, yPos, o41_BlockBigInvincible);
        }
        
        if (obj == "~")
        {
            if (!o41_Game.microInterior && zone != ZONE_WEST_LAMP && zone != ZONE_EAST_LAMP)
                instance_create(xPos, yPos + 16, o41_SlimeHazard);
            else if (o41_Game.microInterior)
                instance_create(xPos, yPos + 16, o41_SlimeHazardCave);
        }
        
        if (obj == "r")
            instance_create(xPos + 8, yPos - 16, o41_Robber);
        
        if (obj == "v")
            instance_create(xPos, yPos, o41_AcidDripper);
        
        if (obj == "-")
        {
            instance_create(xPos, yPos, o41_PlatformMicro);
            j++;
        }
        
        if (obj == "=")
        {
            instance_create(xPos, yPos, o41_HexanHouse);
            j++;
        }
        
        if (obj == "E")
            instance_create(xPos + 16, yPos, o41_DoorMicro);
        
        if (obj == "+")
            instance_create(xPos, yPos, o41_StarSmall);
        
        if (obj == "$")
            instance_create(xPos, yPos, o41_StarMicro);
        
        if (obj == "R" && s.reward != 0)
        {
            if (o41_Game.shrinkZone != SHRINK_CONTROL_REWARD)
            {
                var k = 0;
                var rwdIndex = -1;
                
                while (k < s.reward)
                {
                    rwdIndex++;
                    k += RWD_ODDS[rwdIndex];
                }
                
                if (RWD_OBJECT[rwdIndex] != -4)
                {
                    var rwd = instance_create(xPos, yPos, RWD_OBJECT[rwdIndex]);
                    
                    with (rwd)
                    {
                        if (category == CAT_CREATURE || category == CAT_NPC)
                        {
                            aX += 8;
                            x += 8;
                        }
                        
                        subType = other.RWD_SUBTYPE[rwdIndex];
                    }
                }
            }
            else if (o41_Game.shrinkReward != -4)
            {
                var rwd = instance_create(xPos, yPos, o41_Game.shrinkReward);
                
                with (rwd)
                {
                    if (category == CAT_CREATURE || category == CAT_NPC)
                    {
                        aX += 8;
                        x += 8;
                    }
                    
                    if (category == CAT_BG)
                    {
                        if (object_index == o41_GuardTower)
                        {
                            x -= 32;
                            y = 368;
                        }
                    }
                }
            }
        }
        
        if (obj == "*" && rewardRoll != 0)
            instance_create(xPos, yPos, o41_GuaranteedReward);
        
        if (obj == "H")
            instance_create(xPos, yPos + 8, o41_HPGain);
        
        if (obj == "U")
            instance_create(xPos, yPos + 8, o41_HPUpgradeHalf);
        
        if (s.starting && obj == "M")
        {
            with (o41_Mini)
            {
                x = xPos + 8;
                y = yPos + 3;
                aX = x;
                aY = y;
            }
        }
        
        if (obj == "F")
            instance_create(xPos + 8, yPos, o41_Flea);
        
        if ((!s.starting || numSubLevels == 1) && (s.reward < 95 || s.reward > 114))
        {
            if (obj == "?")
                obj = string(enemyRoll);
            
            if (o41_Game.microInterior || (!o41_Game.lampOn && scr41_InAtom(1, 1)))
            {
                if (obj == "1")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy1Cave);
                
                if (obj == "2")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy2Cave);
                
                if (obj == "3")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy3Cave);
                
                if (obj == "4")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy4Cave);
                
                if (obj == "5")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy5Cave);
                
                if (obj == "6")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy6Cave);
                
                if (obj == "7")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy7Cave);
                
                if (obj == "8")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy8Cave);
                
                if (obj == "9")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy9Cave);
            }
            else
            {
                if (obj == "1")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy1);
                
                if (obj == "2")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy2);
                
                if (obj == "3")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy3);
                
                if (obj == "4")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy4);
                
                if (obj == "5")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy5);
                
                if (obj == "6")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy6);
                
                if (obj == "7")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy7);
                
                if (obj == "8")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy8);
                
                if (obj == "9")
                    instance_create(xPos + 8, yPos + 8, o41_Enemy9);
            }
        }
        else if (!o41_Game.microInterior)
        {
            if (obj == "5")
                instance_create(xPos + 8, yPos + 8, o41_Enemy5);
            
            if (obj == "7")
                instance_create(xPos + 8, yPos + 8, o41_Enemy7);
        }
        else
        {
            if (obj == "5")
                instance_create(xPos + 8, yPos + 8, o41_Enemy5Cave);
            
            if (obj == "7")
                instance_create(xPos + 8, yPos + 8, o41_Enemy7Cave);
        }
        
        if (obj == "!")
            obj = blockRoll;
        
        if (obj == "o")
            instance_create(xPos, yPos, o41_BlockMicro);
        
        if (obj == "a")
            instance_create(xPos, yPos, o41_RollingBlock);
        
        if (obj == "b")
            instance_create(xPos, yPos, o41_FlyingBlock);
        
        if (obj == "c")
            instance_create(xPos, yPos, o41_ExplodingBlock);
        
        if (obj == "d")
            instance_create(xPos, yPos, o41_PoisonBlock);
        
        if (obj == "e")
            instance_create(xPos, yPos, o41_SturdyBlock);
        
        if (obj == "f")
            instance_create(xPos, yPos, o41_EarthquakeBlock);
        
        if (obj == "g")
            instance_create(xPos, yPos, o41_ReturningBlock);
        
        if (obj == "h")
            instance_create(xPos, yPos, o41_TimeBlock);
    }
    
    xStart += (subLevelWidth[i] * 16);
}

if (instance_number(o41_GuaranteedReward) > 0)
{
    with (o41__Item)
        instance_destroy();
    
    if (verify(o41_GuaranteedReward))
    {
        scr41_SetMicroSeed(5);
        rewardRoll = scr41_GetRewardRoll(o41_Game.smallX, o41_Game.smallY);
        var k = 0;
        var rwdIndex = -1;
        
        while (k < rewardRoll)
        {
            rwdIndex++;
            k += RWD_ODDS[rwdIndex];
        }
        
        if (rwdIndex >= NUM_MJR_RWD)
        {
            instance_create(o41_GuaranteedReward.x, o41_GuaranteedReward.y, o41_StarSmall);
        }
        else
        {
            var rwd = instance_create(o41_GuaranteedReward.x, o41_GuaranteedReward.y, RWD_OBJECT[rwdIndex]);
            
            with (rwd)
            {
                subType = other.RWD_SUBTYPE[rwdIndex];
                guaranteed = true;
            }
        }
        
        with (o41_GuaranteedReward)
            instance_destroy();
    }
}

if (instance_number(o41_RegionalObject) > 0)
{
    if (verify(o41_RegionalObject))
    {
        var objType = scr41_GetRegionalObject();
        var newObj = instance_create(o41_RegionalObject.x, o41_RegionalObject.y, objType);
        
        with (newObj)
        {
            if (category == CAT_CREATURE || category == CAT_NPC)
            {
                aX += 8;
                x += 8;
            }
            
            if (category == CAT_BG)
            {
                if (object_index == o41_GuardTower)
                {
                    x -= 32;
                    y = 368;
                }
            }
        }
        
        with (o41_RegionalObject)
            instance_destroy();
    }
}

seed = abs(scr41_GetMicroSeed(17));
rng_seed(seed);
var caveRoll = scrIRandomRange(1, ODDS_CAVE);
var caveX = (16 * scrIRandomRange(16, 56)) - 16;
var caveY = 16 * scrIRandomRange(20, 28);

if (o41_Game.microMapCeiling)
    caveRoll = false;

if (o41_Game.shrinkZone == SHRINK_NO_REWARD || o41_Game.shrinkZone == SHRINK_CONTROL_REWARD || o41_Game.shrinkZone == SHRINK_NO_CAVE)
    caveRoll = false;

if (caveRoll == 1 && !levelPlan)
{
    var range = 96;
    
    with (o41__Pickup)
    {
        if (x >= (caveX - range) && x <= (caveX + 32 + range))
            instance_destroy();
    }
    
    with (o41__WallBreakable)
    {
        if (x >= (caveX - range) && x <= (caveX + 32 + range))
            instance_destroy();
    }
    
    with (o41__Item)
    {
        if (x >= (caveX - range) && x <= (caveX + 32 + range))
            instance_destroy();
    }
    
    with (o41__NPC)
    {
        if (x >= (caveX - range) && x <= (caveX + 32 + range))
            instance_destroy();
    }
    
    with (o41__Platform)
    {
        if (x >= (caveX - range) && x <= (caveX + 32 + range))
            instance_destroy();
    }
    
    with (o41__Item)
    {
        if (x >= (caveX - range) && x <= (caveX + 32 + range))
            instance_destroy();
    }
    
    with (o41__PickupCreature)
    {
        if (x >= (caveX - range) && x <= (caveX + 32 + range))
            instance_destroy();
    }
    
    with (o41_AcidDripper)
    {
        if (x >= (caveX - range) && x <= (caveX + 32 + range))
            instance_destroy();
    }
    
    instance_create(caveX, caveY, o41_DoorMicro);
    var platWidth = scrChoose(32, 64, 96);
    var i = caveX - platWidth;
    
    while (i <= (caveX + 32 + platWidth))
    {
        instance_create(i, caveY + 16, o41_PlatformMicro);
        i += 32;
    }
    
    platWidth = scrChoose(32, 64, 96);
    var platHeight = scrChoose(caveY - 32, caveY - 64, caveY - 96);
    i = caveX - platWidth;
    
    while (i <= (caveX + 32 + platWidth))
    {
        instance_create(i, platHeight, o41_PlatformMicro);
        i += 32;
    }
}
