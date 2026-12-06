function scr33_LoadLevel(arg0)
{
    lvlDescription = "DEFEAT THE BLUE DISKS!";
    
    for (var p = 1; p <= 2; p++)
    {
        lvlLeadership[p] = 3;
        lvlGold[p] = 4 * UC_AVERAGE_COST;
        lvlCrystalStart[p] = 2;
        
        for (var i = 0; i < NUM_UPGRADES; i++)
            lvlUpgrades[p][i] = false;
        
        if (global.cheatID == 1)
            lvlUpgrades[p][UP_AIMING] = true;
        
        lvlUnitDefault = true;
        
        for (var i = 0; i < POOL_SIZE; i++)
            lvlUnitStart[p][i] = 0;
        
        for (var i = 0; i < RESERVE_SIZE; i++)
            lvlReserveStart[p][i] = 0;
    }
    
    for (var i = 1; i <= UC_NUM_UNITS; i++)
        lvlUnitOn[i] = true;
    
    for (var i = 0; i <= NUM_UPGRADES; i++)
        lvlUpgradeOn[i] = true;
    
    lvlMapLayout = 1;
    lvlMapFixed = false;
    lvlMapAssignDefault = true;
    
    for (var p = 1; p <= 2; p++)
        lvlMapCamp[p] = false;
    
    for (var i = 0; i < NUM_TERRAIN; i++)
        lvlMapAssign[i] = i;
    
    lvlTerrainNW = scrIRandomRange(0, NUM_TERRAIN - 1);
    lvlTerrainNE = scrIRandomRange(0, NUM_TERRAIN - 1);
    lvlTerrainSW = scrIRandomRange(0, NUM_TERRAIN - 1);
    lvlTerrainSE = scrIRandomRange(0, NUM_TERRAIN - 1);
    lvlInCastle = false;
    lvlArenaDefault = true;
    
    for (var i = 0; i < LEVEL_WIDTH; i++)
    {
        for (var j = 0; j < LEVEL_HEIGHT; j++)
            lvlArena[i][j] = 0;
    }
    
    lvlExcludeSand = false;
    lvlExcludeWater = false;
    lvlExcludeLifeGain = false;
    lvlExtraGold = false;
    lvlMaxGoldAndLife = false;
    lvlDifficulty = DIFF_EASY;
    LEVEL_HEIGHT = 2;
    lvlLateFogWarning = false;
    lvlSymmetry = false;
    
    if (arg0 == -1)
    {
        for (var p = 1; p <= 2; p++)
            lvlCrystalStart[p] = 2;
        
        lvlUnitDefault = true;
        lvlUnitOn[UnknownEnum.Value_15] = false;
        lvlInCastle = scrChoose(false, false, false, false, true);
        LEVEL_HEIGHT = scrChoose(1, 2, 2, 2);
        
        if (lvlInCastle)
        {
            lvlTerrainNW = TERRAIN_WALL;
            lvlTerrainNE = TERRAIN_WALL;
            lvlTerrainSW = TERRAIN_WALL;
            lvlTerrainSE = TERRAIN_WALL;
        }
        else
        {
            lvlTerrainNW = scrIRandomRange(0, NUM_TERRAIN - 1);
            lvlTerrainNE = scrIRandomRange(0, NUM_TERRAIN - 1);
            lvlTerrainSW = scrIRandomRange(0, NUM_TERRAIN - 1);
            lvlTerrainSE = scrIRandomRange(0, NUM_TERRAIN - 1);
            
            if (lvlTerrainNW == TERRAIN_WATER || lvlTerrainSE == TERRAIN_WATER)
            {
                lvlTerrainNW = TERRAIN_WATER;
                lvlTerrainSE = TERRAIN_WATER;
            }
        }
        
        lvlArenaDefault = true;
        lvlDifficulty = DIFF_CURRENT;
    }
    
    if (arg0 == -2)
    {
        for (var p = 1; p <= 2; p++)
        {
            lvlGold[p] = 15;
            lvlCrystalStart[p] = 2;
            lvlUnitDefault = true;
        }
        
        lvlUnitOn[UnknownEnum.Value_15] = false;
        lvlMapLayout = scrChoose(0, 1, 2, 3);
        lvlMapFixed = false;
        lvlMapAssignDefault = true;
        lvlDifficulty = DIFF_CURRENT;
        
        if (numPlayers == 2 || metaMode == META_STREAK)
            lvlSymmetry = true;
    }
    
    if (arg0 == 1)
    {
        lvlDescription = scrStringExt("scenario_desc_" + string(arg0), "*", 192, 0);
        lvlCrystalStart[1] = 0;
        lvlCrystalStart[2] = 0;
        lvlUnitDefault = false;
        lvlUnitStart[1][0] = UnknownEnum.Value_1;
        lvlUnitStart[1][1] = UnknownEnum.Value_1;
        lvlReserveStart[1][0] = UnknownEnum.Value_15;
        lvlReserveStart[1][1] = UnknownEnum.Value_1;
        lvlReserveStart[1][2] = UnknownEnum.Value_1;
        lvlUnitStart[2][0] = UnknownEnum.Value_1;
        lvlUnitStart[2][1] = UnknownEnum.Value_1;
        lvlReserveStart[2][0] = UnknownEnum.Value_1;
        lvlReserveStart[2][1] = UnknownEnum.Value_1;
        lvlGold[1] = 3 * UC_AVERAGE_COST;
        lvlGold[2] = 3 * UC_AVERAGE_COST;
        lvlUnitOn[UnknownEnum.Value_2] = false;
        lvlUnitOn[UnknownEnum.Value_5] = false;
        lvlUnitOn[UnknownEnum.Value_6] = false;
        lvlUnitOn[UnknownEnum.Value_7] = false;
        lvlUnitOn[UnknownEnum.Value_8] = false;
        lvlUnitOn[UnknownEnum.Value_9] = false;
        lvlUnitOn[UnknownEnum.Value_11] = false;
        lvlUnitOn[UnknownEnum.Value_10] = false;
        lvlUnitOn[UnknownEnum.Value_12] = false;
        lvlUnitOn[UnknownEnum.Value_13] = false;
        lvlUnitOn[UnknownEnum.Value_14] = false;
        lvlUpgradeOn[UP_BALLISTICS] = false;
        lvlUpgradeOn[UP_BARGAINING] = false;
        lvlUpgradeOn[UP_MINING] = false;
        lvlUpgradeOn[UP_LOGISTICS] = false;
        lvlExcludeWater = true;
        lvlExcludeSand = true;
        lvlMaxGoldAndLife = true;
        lvlMapCamp[1] = true;
        lvlMapCamp[2] = true;
        lvlMapLayout = 4;
        lvlMapFixed = true;
        lvlMapAssignDefault = false;
        lvlDifficulty = DIFF_EXTRA_EASY;
        LEVEL_HEIGHT = 1;
        lvlLateFogWarning = true;
    }
    
    if (arg0 == 2)
    {
        lvlDescription = scrStringExt("scenario_desc_" + string(arg0), "*", 192, 0);
        lvlGold[1] = 4 * UC_AVERAGE_COST;
        lvlGold[2] = 3 * UC_AVERAGE_COST;
        lvlUnitDefault = false;
        lvlUnitStart[1][0] = UnknownEnum.Value_2;
        lvlUnitStart[1][1] = UnknownEnum.Value_2;
        lvlReserveStart[1][0] = UnknownEnum.Value_15;
        lvlReserveStart[1][1] = UnknownEnum.Value_2;
        lvlReserveStart[1][2] = UnknownEnum.Value_2;
        lvlUnitStart[2][0] = UnknownEnum.Value_1;
        lvlUnitStart[2][1] = UnknownEnum.Value_1;
        lvlReserveStart[2][0] = UnknownEnum.Value_15;
        lvlReserveStart[2][1] = UnknownEnum.Value_1;
        lvlReserveStart[2][2] = UnknownEnum.Value_1;
        lvlUnitOn[UnknownEnum.Value_15] = false;
        lvlUnitOn[UnknownEnum.Value_5] = false;
        lvlUnitOn[UnknownEnum.Value_6] = false;
        lvlUnitOn[UnknownEnum.Value_7] = false;
        lvlUnitOn[UnknownEnum.Value_8] = false;
        lvlUnitOn[UnknownEnum.Value_9] = false;
        lvlUnitOn[UnknownEnum.Value_11] = false;
        lvlUnitOn[UnknownEnum.Value_10] = false;
        lvlUnitOn[UnknownEnum.Value_12] = false;
        lvlUnitOn[UnknownEnum.Value_13] = false;
        lvlUnitOn[UnknownEnum.Value_14] = false;
        lvlUpgradeOn[UP_MEDICINE] = false;
        lvlUpgradeOn[UP_BARGAINING] = false;
        lvlUpgradeOn[UP_MINING] = false;
        lvlUpgradeOn[UP_LOGISTICS] = false;
        lvlUpgradeOn[UP_AIMING] = false;
        lvlExcludeWater = true;
        lvlMapCamp[1] = true;
        lvlMapCamp[2] = true;
        lvlMapLayout = 5;
        lvlMapFixed = true;
        lvlMapAssignDefault = false;
        lvlDifficulty = DIFF_EASY;
    }
    
    if (arg0 == 3)
    {
        lvlDescription = scrStringExt("scenario_desc_" + string(arg0), "*", 192, 0);
        lvlUnitDefault = true;
        lvlGold[1] = 4 * UC_AVERAGE_COST;
        lvlGold[2] = 3 * UC_AVERAGE_COST;
        lvlUnitOn[UnknownEnum.Value_13] = false;
        lvlUnitOn[UnknownEnum.Value_6] = false;
        lvlUnitOn[UnknownEnum.Value_7] = false;
        lvlUnitOn[UnknownEnum.Value_8] = false;
        lvlUnitOn[UnknownEnum.Value_9] = false;
        lvlUnitOn[UnknownEnum.Value_11] = false;
        lvlUnitOn[UnknownEnum.Value_10] = false;
        lvlUnitOn[UnknownEnum.Value_12] = false;
        lvlUnitOn[UnknownEnum.Value_14] = false;
        lvlUpgradeOn[UP_BARGAINING] = false;
        lvlUpgradeOn[UP_MINING] = false;
        lvlUpgradeOn[UP_LOGISTICS] = false;
        lvlUpgradeOn[UP_AIMING] = false;
        lvlMapCamp[1] = true;
        lvlMapCamp[2] = true;
        lvlMapLayout = 6;
        lvlMapFixed = true;
        lvlMapAssignDefault = false;
        lvlDifficulty = DIFF_EASY;
    }
    
    if (arg0 == 4)
    {
        lvlDescription = scrStringExt("scenario_desc_" + string(arg0), "*", 192, 0);
        lvlUnitDefault = true;
        lvlGold[1] = 4 * UC_AVERAGE_COST;
        lvlGold[2] = 3 * UC_AVERAGE_COST;
        lvlUnitOn[UnknownEnum.Value_6] = false;
        lvlUnitOn[UnknownEnum.Value_7] = false;
        lvlUnitOn[UnknownEnum.Value_8] = false;
        lvlUnitOn[UnknownEnum.Value_9] = false;
        lvlUnitOn[UnknownEnum.Value_12] = false;
        lvlUnitOn[UnknownEnum.Value_14] = false;
        lvlUpgradeOn[UP_BARGAINING] = false;
        lvlUpgradeOn[UP_MINING] = false;
        lvlUpgradeOn[UP_LOGISTICS] = false;
        lvlMapCamp[1] = true;
        lvlMapCamp[2] = true;
        lvlMapLayout = 7;
        lvlMapFixed = true;
        lvlMapAssignDefault = false;
        lvlDifficulty = DIFF_EASY;
    }
    
    if (arg0 == 5)
    {
        lvlDescription = scrStringExt("scenario_desc_" + string(arg0), "*", 192, 0);
        lvlUnitDefault = false;
        lvlGold[1] = 3 * UC_AVERAGE_COST;
        lvlGold[2] = 3 * UC_AVERAGE_COST;
        lvlUnitStart[1][0] = UnknownEnum.Value_15;
        lvlUnitStart[1][1] = UnknownEnum.Value_6;
        lvlUnitStart[1][2] = UnknownEnum.Value_6;
        lvlReserveStart[1][0] = UnknownEnum.Value_15;
        lvlReserveStart[1][1] = UnknownEnum.Value_6;
        lvlReserveStart[1][2] = UnknownEnum.Value_6;
        lvlUnitStart[2][0] = UnknownEnum.Value_3;
        lvlUnitStart[2][1] = UnknownEnum.Value_1;
        lvlUnitStart[2][2] = UnknownEnum.Value_1;
        lvlReserveStart[2][0] = UnknownEnum.Value_15;
        lvlReserveStart[2][1] = UnknownEnum.Value_1;
        lvlReserveStart[2][2] = UnknownEnum.Value_1;
        lvlUnitOn[UnknownEnum.Value_7] = false;
        lvlUnitOn[UnknownEnum.Value_8] = false;
        lvlUnitOn[UnknownEnum.Value_9] = false;
        lvlUnitOn[UnknownEnum.Value_12] = false;
        lvlUnitOn[UnknownEnum.Value_14] = false;
        lvlUpgradeOn[UP_BARGAINING] = false;
        lvlUpgradeOn[UP_MINING] = false;
        lvlMapCamp[1] = true;
        lvlMapCamp[2] = false;
        lvlMapLayout = 8;
        lvlMapFixed = true;
        lvlMapAssignDefault = false;
        lvlExcludeLifeGain = true;
        lvlDifficulty = DIFF_EASY;
    }
    
    if (arg0 == 6)
    {
        lvlDescription = scrStringExt("scenario_desc_" + string(arg0), "*", 192, 0);
        lvlUnitDefault = true;
        lvlGold[1] = 4 * UC_AVERAGE_COST;
        lvlGold[2] = 4 * UC_AVERAGE_COST;
        lvlUnitOn[UnknownEnum.Value_8] = false;
        lvlUnitOn[UnknownEnum.Value_12] = false;
        lvlUnitOn[UnknownEnum.Value_15] = false;
        lvlMapLayout = 9;
        lvlMapFixed = true;
        lvlMapAssignDefault = false;
        lvlDifficulty = DIFF_MEDIUM;
    }
    
    if (arg0 == 7)
    {
        lvlDescription = scrStringExt("scenario_desc_" + string(arg0), "*", 192, 0);
        lvlUnitDefault = false;
        lvlGold[1] = 2 * UC_AVERAGE_COST;
        lvlGold[2] = 3 * UC_AVERAGE_COST;
        lvlUnitStart[1][0] = UnknownEnum.Value_15;
        lvlUnitStart[1][1] = UnknownEnum.Value_8;
        lvlUnitStart[1][2] = UnknownEnum.Value_8;
        lvlReserveStart[1][0] = UnknownEnum.Value_15;
        lvlReserveStart[1][1] = UnknownEnum.Value_8;
        lvlReserveStart[1][2] = UnknownEnum.Value_8;
        lvlUnitStart[2][0] = UnknownEnum.Value_1;
        lvlUnitStart[2][1] = UnknownEnum.Value_1;
        lvlReserveStart[2][0] = UnknownEnum.Value_15;
        lvlReserveStart[2][1] = UnknownEnum.Value_1;
        lvlReserveStart[2][2] = UnknownEnum.Value_1;
        lvlUnitOn[UnknownEnum.Value_12] = false;
        lvlUnitOn[UnknownEnum.Value_6] = false;
        lvlUnitOn[UnknownEnum.Value_7] = false;
        lvlUnitOn[UnknownEnum.Value_13] = false;
        lvlUnitOn[UnknownEnum.Value_14] = false;
        lvlUnitOn[UnknownEnum.Value_5] = false;
        lvlMapLayout = 10;
        lvlMapFixed = true;
        lvlMapAssignDefault = false;
        lvlDifficulty = DIFF_MEDIUM;
    }
    
    if (arg0 == 8)
    {
        lvlDescription = scrStringExt("scenario_desc_" + string(arg0), "*", 192, 0);
        lvlUnitDefault = false;
        lvlGold[1] = 0;
        lvlGold[2] = 3 * UC_AVERAGE_COST;
        lvlUnitStart[1][0] = UnknownEnum.Value_12;
        lvlUnitStart[1][1] = UnknownEnum.Value_12;
        lvlUnitStart[1][2] = UnknownEnum.Value_12;
        lvlUnitStart[1][2] = UnknownEnum.Value_12;
        lvlUnitStart[2][0] = UnknownEnum.Value_1;
        lvlUnitStart[2][1] = UnknownEnum.Value_1;
        lvlUnitStart[2][1] = UnknownEnum.Value_1;
        lvlUpgradeOn[UP_BALLISTICS] = false;
        lvlUpgradeOn[UP_MINING] = false;
        lvlUpgradeOn[UP_BARGAINING] = false;
        lvlUpgradeOn[UP_LOGISTICS] = false;
        lvlUnitOn[UnknownEnum.Value_12] = false;
        lvlUnitOn[UnknownEnum.Value_7] = false;
        lvlExtraGold = true;
        lvlMapLayout = 11;
        lvlMapFixed = true;
        lvlMapAssignDefault = false;
        lvlDifficulty = DIFF_MEDIUM;
    }
    
    if (arg0 == 9)
    {
        lvlDescription = scrStringExt("scenario_desc_" + string(arg0), "*", 192, 0);
        lvlUnitDefault = true;
        lvlGold[1] = 15;
        lvlGold[2] = 15;
        lvlUnitOn[UnknownEnum.Value_15] = false;
        lvlMapLayout = 12;
        lvlMapFixed = true;
        lvlMapAssignDefault = false;
        lvlDifficulty = DIFF_MEDIUM;
    }
    
    if (arg0 == 10)
    {
        lvlDescription = scrStringExt("scenario_desc_" + string(arg0), "*", 192, 0);
        lvlUnitDefault = false;
        lvlGold[1] = 15;
        lvlGold[2] = 15;
        lvlUnitStart[1][0] = UnknownEnum.Value_1;
        lvlUnitStart[1][1] = UnknownEnum.Value_1;
        lvlReserveStart[1][0] = UnknownEnum.Value_15;
        lvlReserveStart[1][1] = UnknownEnum.Value_1;
        lvlReserveStart[1][2] = UnknownEnum.Value_1;
        lvlUnitStart[2][0] = UnknownEnum.Value_1;
        lvlUnitStart[2][1] = UnknownEnum.Value_1;
        lvlReserveStart[2][0] = UnknownEnum.Value_16;
        lvlReserveStart[2][1] = UnknownEnum.Value_1;
        lvlReserveStart[2][2] = UnknownEnum.Value_1;
        lvlUnitOn[UnknownEnum.Value_15] = false;
        lvlMapLayout = 3;
        lvlMapFixed = false;
        lvlMapAssignDefault = true;
        lvlDifficulty = DIFF_HARD;
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3,
    Value_5 = 5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10,
    Value_11,
    Value_12,
    Value_13,
    Value_14,
    Value_15,
    Value_16
}
