if (subState == 0)
{
    subState = 1;
    
    if (firstPlayer == 0)
        player = scrChoose(1, 2);
    else
        player = firstPlayer;
    
    if (player == 1 || numPlayers == 2)
        controller = player;
    else
        controller = 3;
    
    if (aiVersus)
        controller = 3;
    
    god = 0;
    action = -4;
    program = -4;
    actionIndex = -1;
    actionHighlight = -2;
    upgradeIndex = 0;
    subY = 0;
    subChoice = false;
    nextActionPrompt = false;
    transfer = false;
    mirX = 0;
    mirChoice = false;
    selX = 0;
    selY = 0;
    fromX = 0;
    fromY = 0;
    selectMode = 0;
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
            selectable[i][j] = false;
    }
    
    numSelectable = 0;
    aiSaveFossils = 0;
    seventhFlagX = -1;
    seventhFlagY = -1;
    winner = 0;
    winStyle = 0;
    
    for (var p = 1; p <= 2; p++)
        flagCounter[p] = 0;
    
    if (custom)
    {
        AI_LEARNING = false;
        AI_COUNTERDRAFT = false;
        AI_GOD_IQ = 1;
        AI_MOVE_IQ = 1;
        AI_RECRUIT_IQ = 1;
        AI_EXTRA_BLESSING = false;
        AI_COMBAT_PREDICTION = false;
        AI_RAZE_AND_FLEE = false;
        AI_SAVE_FOSSILS = false;
        AI_SPYING = false;
        AI_EXTRA_SEEDS = 0;
        AI_EXTRA_CASTLE = false;
        AI_MAP_FAIRNESS_LOW = 0;
        AI_MAP_FAIRNESS_HIGH = 0;
        
        for (var k = 0; k < NUM_UNITS; k++)
            AI_EXTRA_UNITS[k] = 0;
        
        if (aiDifficulty == 1)
        {
            AI_LEARNING = true;
            AI_COUNTERDRAFT = true;
            AI_GOD_IQ = 2;
            AI_MOVE_IQ = 4;
            AI_RECRUIT_IQ = 4;
        }
        else if (aiDifficulty == 2)
        {
            AI_LEARNING = true;
            AI_COUNTERDRAFT = true;
            AI_GOD_IQ = 3;
            AI_MOVE_IQ = 4;
            AI_RECRUIT_IQ = 4;
            AI_COMBAT_PREDICTION = true;
            AI_RAZE_AND_FLEE = true;
            AI_SAVE_FOSSILS = true;
        }
        else if (aiDifficulty == 3)
        {
            AI_EXTRA_UNITS[ARCHERS] = 2;
            AI_LEARNING = true;
            AI_COUNTERDRAFT = true;
            AI_GOD_IQ = 3;
            AI_MOVE_IQ = 4;
            AI_RECRUIT_IQ = 4;
            AI_COMBAT_PREDICTION = true;
            AI_RAZE_AND_FLEE = true;
            AI_SAVE_FOSSILS = true;
            AI_EXTRA_SEEDS = 15;
        }
        else if (aiDifficulty == 4)
        {
            AI_EXTRA_UNITS[ARCHERS] = 2;
            AI_LEARNING = true;
            AI_COUNTERDRAFT = true;
            AI_GOD_IQ = 3;
            AI_MOVE_IQ = 4;
            AI_RECRUIT_IQ = 4;
            AI_COMBAT_PREDICTION = true;
            AI_RAZE_AND_FLEE = true;
            AI_SAVE_FOSSILS = true;
            AI_EXTRA_SEEDS = 15;
            AI_EXTRA_CASTLE = true;
        }
        else if (aiDifficulty == 5)
        {
            AI_EXTRA_UNITS[ARCHERS] = 2;
            AI_LEARNING = true;
            AI_COUNTERDRAFT = true;
            AI_GOD_IQ = 3;
            AI_MOVE_IQ = 4;
            AI_RECRUIT_IQ = 4;
            AI_COMBAT_PREDICTION = true;
            AI_RAZE_AND_FLEE = true;
            AI_SAVE_FOSSILS = true;
            AI_EXTRA_SEEDS = 15;
            AI_EXTRA_CASTLE = true;
            AI_EXTRA_BLESSING = true;
        }
        else if (aiDifficulty == 6)
        {
            AI_EXTRA_UNITS[ARCHERS] = 2;
            AI_LEARNING = true;
            AI_COUNTERDRAFT = true;
            AI_GOD_IQ = 3;
            AI_MOVE_IQ = 4;
            AI_RECRUIT_IQ = 4;
            AI_COMBAT_PREDICTION = true;
            AI_RAZE_AND_FLEE = true;
            AI_SAVE_FOSSILS = true;
            AI_EXTRA_SEEDS = 40;
            AI_EXTRA_CASTLE = true;
            AI_EXTRA_BLESSING = true;
        }
        else if (aiDifficulty == 7)
        {
            AI_EXTRA_UNITS[ARCHERS] = 2;
            AI_LEARNING = true;
            AI_COUNTERDRAFT = true;
            AI_GOD_IQ = 3;
            AI_MOVE_IQ = 4;
            AI_RECRUIT_IQ = 4;
            AI_COMBAT_PREDICTION = true;
            AI_RAZE_AND_FLEE = true;
            AI_SAVE_FOSSILS = true;
            AI_EXTRA_SEEDS = 40;
            AI_EXTRA_CASTLE = true;
            AI_EXTRA_BLESSING = true;
            AI_SPYING = true;
        }
        
        if (mapBalance == 5)
        {
            AI_MAP_FAIRNESS_LOW = -4;
            AI_MAP_FAIRNESS_HIGH = 4;
        }
        else
        {
            AI_MAP_FAIRNESS_LOW = 2 * (mapBalance - 2);
            AI_MAP_FAIRNESS_HIGH = 2 * (mapBalance - 2);
        }
    }
    else if (numPlayers == 2)
    {
        AI_LEARNING = false;
        AI_COUNTERDRAFT = false;
        AI_EXTRA_SEEDS = 0;
        AI_EXTRA_CASTLE = false;
        AI_GOD_IQ = 1;
        AI_MOVE_IQ = 1;
        AI_RECRUIT_IQ = 1;
        AI_EXTRA_BLESSING = false;
        AI_COMBAT_PREDICTION = false;
        AI_RAZE_AND_FLEE = false;
        AI_SAVE_FOSSILS = false;
        AI_SPYING = false;
        AI_MAP_FAIRNESS_LOW = 0;
        AI_MAP_FAIRNESS_HIGH = 0;
        
        for (var k = 0; k < NUM_UNITS; k++)
            AI_EXTRA_UNITS[k] = 0;
        
        NUM_MOUNTAINS = 4;
        NUM_CONTROL_POINTS = 0;
        seventhFlagTimer = SEVENTH_FLAG_DEFAULT_2P;
    }
    else if (scenarioY == 0)
    {
        AI_LEARNING = false;
        AI_COUNTERDRAFT = false;
        AI_EXTRA_SEEDS = 0;
        AI_EXTRA_CASTLE = false;
        AI_GOD_IQ = 1;
        AI_MOVE_IQ = 1;
        AI_RECRUIT_IQ = 1;
        AI_EXTRA_BLESSING = false;
        AI_COMBAT_PREDICTION = false;
        AI_RAZE_AND_FLEE = false;
        AI_SAVE_FOSSILS = false;
        AI_SPYING = false;
        SCRAMBLED_ACTIONS = false;
        AI_MAP_FAIRNESS_LOW = -4;
        AI_MAP_FAIRNESS_HIGH = -2;
        
        for (var k = 0; k < NUM_UNITS; k++)
            AI_EXTRA_UNITS[k] = 0;
        
        NUM_MOUNTAINS = 4;
        NUM_CONTROL_POINTS = 0;
        seventhFlagTimer = -1;
    }
    else if (scenarioY == 1)
    {
        AI_SPYING = false;
        AI_LEARNING = true;
        AI_COUNTERDRAFT = true;
        AI_EXTRA_SEEDS = 0;
        AI_EXTRA_CASTLE = false;
        AI_GOD_IQ = 2;
        AI_MOVE_IQ = 4;
        AI_RECRUIT_IQ = 4;
        AI_EXTRA_BLESSING = false;
        AI_COMBAT_PREDICTION = false;
        AI_RAZE_AND_FLEE = true;
        AI_SAVE_FOSSILS = false;
        AI_SPYING = false;
        SCRAMBLED_ACTIONS = false;
        AI_MAP_FAIRNESS_LOW = 0;
        AI_MAP_FAIRNESS_HIGH = 0;
        
        for (var k = 0; k < NUM_UNITS; k++)
            AI_EXTRA_UNITS[k] = 0;
        
        NUM_MOUNTAINS = 4;
        NUM_CONTROL_POINTS = 0;
        seventhFlagTimer = -1;
    }
    else if (scenarioY == 2)
    {
        AI_LEARNING = true;
        AI_COUNTERDRAFT = true;
        AI_EXTRA_SEEDS = 15;
        AI_EXTRA_CASTLE = false;
        AI_GOD_IQ = 3;
        AI_MOVE_IQ = 4;
        AI_RECRUIT_IQ = 4;
        AI_EXTRA_BLESSING = false;
        AI_COMBAT_PREDICTION = true;
        AI_RAZE_AND_FLEE = true;
        AI_SAVE_FOSSILS = true;
        AI_SPYING = false;
        SCRAMBLED_ACTIONS = false;
        AI_MAP_FAIRNESS_LOW = 2;
        AI_MAP_FAIRNESS_HIGH = 2;
        
        for (var k = 0; k < NUM_UNITS; k++)
            AI_EXTRA_UNITS[k] = 0;
        
        AI_EXTRA_UNITS[ARCHERS] = 2;
        NUM_MOUNTAINS = 4;
        NUM_CONTROL_POINTS = 0;
        seventhFlagTimer = -1;
    }
    else if (scenarioY >= 3)
    {
        AI_LEARNING = true;
        AI_COUNTERDRAFT = true;
        AI_EXTRA_SEEDS = 15;
        AI_EXTRA_CASTLE = false;
        AI_GOD_IQ = 3;
        AI_MOVE_IQ = 4;
        AI_RECRUIT_IQ = 4;
        AI_EXTRA_BLESSING = false;
        AI_COMBAT_PREDICTION = true;
        AI_RAZE_AND_FLEE = true;
        AI_SAVE_FOSSILS = true;
        AI_SPYING = false;
        SCRAMBLED_ACTIONS = false;
        AI_MAP_FAIRNESS_LOW = 2;
        AI_MAP_FAIRNESS_HIGH = 2;
        
        for (var k = 0; k < NUM_UNITS; k++)
            AI_EXTRA_UNITS[k] = 0;
        
        AI_EXTRA_UNITS[ARCHERS] = 2;
        NUM_MOUNTAINS = scrIRandomRange(3, 6);
        NUM_CONTROL_POINTS = 0;
        seventhFlagTimer = -1;
        
        if (scenarioY == 3)
        {
            AI_EXTRA_SEEDS += 25;
        }
        else if (scenarioY == 4)
        {
            AI_EXTRA_CASTLE = true;
        }
        else if (scenarioY == 5)
        {
            AI_EXTRA_BLESSING = true;
        }
        else if (scenarioY == 6)
        {
            SCRAMBLED_ACTIONS = true;
        }
        else if (scenarioY == 7)
        {
            AI_EXTRA_SEEDS += 25;
            SCRAMBLED_ACTIONS = true;
            AI_EXTRA_BLESSING = true;
            AI_EXTRA_CASTLE = true;
            AI_MAP_FAIRNESS_LOW = 2;
            AI_MAP_FAIRNESS_HIGH = 4;
            NUM_CONTROL_POINTS = 4;
        }
    }
    
    aiTimer = 0;
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            holdValue[i][j] = 0;
            ownValue[i][j] = 0;
            harassValue[i][j] = 0;
            threatValue = 0;
        }
    }
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
            aiKnowledge[i][j] = false;
    }
    
    oppMainUnit = -1;
    
    if (!fogOfWar)
        AI_SPYING = true;
    
    for (var i = 0; i < NUM_GODS; i++)
    {
        godAvail[i] = GOD_COOLDOWN - 1;
        godPower[1][i] = 0;
        godPower[2][i] = 0;
        godPowerFlicker = 0;
        godUpgrades[1][i] = 0;
        godUpgrades[2][i] = 0;
        godPrograms[1][i] = instance_create(-32, -32, o50_Program);
        godPrograms[2][i] = instance_create(-32, -32, o50_Program);
    }
    
    var godUsed1 = scrIRandomRange(0, NUM_GODS - 1);
    
    do
        godUsed2 = scrIRandomRange(0, NUM_GODS - 1);
    until (godUsed2 != godUsed1);
    
    godAvail[godUsed1] = GOD_COOLDOWN - 2;
    godAvail[godUsed2] = GOD_COOLDOWN - 3;
    
    if (SCRAMBLED_ACTIONS)
    {
        for (var i = 0; i < NUM_GODS; i++)
        {
            for (var j = 0; j < NUM_GODS; j++)
                godWeight[i][j] = 0;
        }
        
        SWAP_ARCHERS_KNIGHTS = scrChoose(false, true);
        var alist = ds_list_create();
        
        for (k = 0; k < 15; k++)
            ds_list_set(alist, k, k);
        
        var goodShuffle;
        
        do
        {
            scrShuffle(alist);
            goodShuffle = true;
            
            for (var i = 0; i < NUM_GODS; i++)
            {
                var hasMove = 0;
                var hasRecruit = 0;
                var hasBuild = 0;
                var hasMiracle = 0;
                
                for (var j = 0; j < NUM_ACTIONS_PER_GOD; j++)
                {
                    var listIndex = (3 * i) + j;
                    var actionID = ds_list_find_value(alist, listIndex);
                    
                    if (actionID == 2 || actionID == 3 || actionID == 10 || actionID == 14)
                        hasMove++;
                    
                    if (actionID == 1 || actionID == 5 || actionID == 13)
                        hasRecruit++;
                    
                    if (actionID == 4 || actionID == 7)
                        hasBuild++;
                    
                    if (actionID == 8 || actionID == 14)
                        hasMiracle++;
                    
                    if (hasMove > 1 || hasRecruit > 1 || hasBuild > 1 || hasMiracle > 1)
                        goodShuffle = false;
                }
            }
        }
        until (goodShuffle);
        
        var k = 0;
        
        for (var i = 0; i < NUM_GODS; i++)
        {
            for (var j = 0; j < 3; j++)
            {
                GOD_ACTIONS[i][j] = ds_list_find_value(alist, k);
                godWeight[i][floor(ds_list_find_value(alist, k) / 3)]++;
                k++;
            }
        }
        
        ds_list_destroy(alist);
        alist = -1;
        
        for (var i = 0; i < NUM_GODS; i++)
        {
            primaryGod[i] = -1;
            var _bestWeight = 0;
            var j = NUM_GODS - 1;
            
            while (j >= 0)
            {
                var _previouslyUsed = false;
                k = i - 1;
                
                while (k >= 0)
                {
                    if (primaryGod[k] == j)
                        _previouslyUsed = true;
                    
                    k--;
                }
                
                if (godWeight[i][j] > _bestWeight && !_previouslyUsed)
                {
                    _bestWeight = godWeight[i][j];
                    primaryGod[i] = j;
                }
                
                j--;
            }
        }
        
        for (var i = 0; i < NUM_GODS; i++)
        {
            if (primaryGod[i] == -1)
            {
                var _previouslyUsed;
                
                do
                {
                    primaryGod[i] = scrIRandomRange(0, NUM_GODS - 1);
                    _previouslyUsed = false;
                    
                    for (var j = 0; j < NUM_GODS; j++)
                    {
                        if (j != i && primaryGod[j] == primaryGod[i])
                            _previouslyUsed = true;
                    }
                }
                until (!_previouslyUsed);
            }
        }
        
        for (var i = 0; i < NUM_GODS; i++)
        {
            GOD_NAMES[i] = scrString("god_names_scrambled_" + string(primaryGod[i] + 1));
            GOD_PORTRAITS[i] = primaryGod[i];
        }
    }
    else
    {
        SWAP_ARCHERS_KNIGHTS = false;
        GOD_NAMES[LEADERSHIP] = scrStringExt("god_names_1", "*", 9, 0);
        GOD_NAMES[WAR] = scrStringExt("god_names_2", "*", 9, 0);
        GOD_NAMES[PLENTY] = scrStringExt("god_names_3", "*", 9, 0);
        GOD_NAMES[EXPLORATION] = scrStringExt("god_names_4", "*", 9, 0);
        GOD_NAMES[MYSTICISM] = scrStringExt("god_names_5", "*", 9, 0);
        GOD_PORTRAITS[LEADERSHIP] = 0;
        GOD_PORTRAITS[WAR] = 1;
        GOD_PORTRAITS[PLENTY] = 2;
        GOD_PORTRAITS[EXPLORATION] = 3;
        GOD_PORTRAITS[MYSTICISM] = 4;
        var k = 0;
        
        for (var i = 0; i < NUM_GODS; i++)
        {
            for (var j = 0; j < 3; j++)
            {
                GOD_ACTIONS[i][j] = k;
                k++;
            }
        }
    }
    
    for (var p = 1; p <= 2; p++)
    {
        for (var g = 0; g < NUM_GODS; g++)
        {
            for (var a = 0; a < NUM_ACTIONS_PER_GOD; a++)
                scr50_LoadAction(p, g, a, 0);
        }
    }
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
            map[i][j] = instance_create(-32, -32, o50_Location);
    }
    
    var startX1 = scrIRandomRange(0, 1);
    var startY1 = scrIRandomRange(0, 1);
    var p1Base = map[startX1][startY1];
    p1Base.owner = 1;
    p1Base.terrain = CASTLE_P1;
    var startX2 = scrIRandomRange(GRID_X_NUM - 2, GRID_X_NUM - 1);
    var startY2 = scrIRandomRange(GRID_Y_NUM - 2, GRID_Y_NUM - 1);
    var p2Base = map[startX2][startY2];
    p2Base.owner = 2;
    p2Base.terrain = CASTLE_P2;
    var mapFairness, castleIndex, openSpot, xPos, yPos;
    
    do
    {
        castleLocations = false;
        castleIndex = 0;
        
        for (var k = 0; k < NUM_NEUTRAL_CASTLES; k++)
        {
            reps = 0;
            
            do
            {
                xPos = scrIRandomRange(0, GRID_X_NUM - 1);
                yPos = scrIRandomRange(0, GRID_Y_NUM - 1);
                openSpot = true;
                var loc = map[xPos][yPos];
                
                if (abs(loc.terrain) == MOUNTAIN)
                    openSpot = false;
                
                if (loc.owner)
                    openSpot = false;
                
                var i = castleIndex - 1;
                
                while (i >= 0)
                {
                    var cX = castleLocations[i][0];
                    var cY = castleLocations[i][1];
                    
                    if (xPos == cX && yPos == cY)
                        openSpot = false;
                    
                    if ((abs(xPos - cX) + abs(yPos - cY)) == 1)
                        openSpot = false;
                    
                    i--;
                }
                
                if ((abs(xPos - startX1) + abs(yPos - startY1)) == 1)
                    openSpot = false;
                
                if ((abs(xPos - startX2) + abs(yPos - startY2)) == 1)
                    openSpot = false;
                
                reps++;
                
                if (reps >= 50)
                    break;
            }
            until (openSpot);
            
            castleLocations[castleIndex][0] = xPos;
            castleLocations[castleIndex][1] = yPos;
            castleIndex++;
        }
        
        var p1CastleDistance = 0;
        var p2CastleDistance = 0;
        
        for (var i = 0; i < castleIndex; i++)
        {
            p1CastleDistance += abs(castleLocations[i][0] - startX1);
            p1CastleDistance += abs(castleLocations[i][1] - startY1);
            p2CastleDistance += abs(castleLocations[i][0] - startX2);
            p2CastleDistance += abs(castleLocations[i][1] - startY2);
        }
        
        mapFairness = p1CastleDistance - p2CastleDistance;
    }
    until (mapFairness >= AI_MAP_FAIRNESS_LOW && mapFairness <= AI_MAP_FAIRNESS_HIGH);
    
    for (var i = 0; i < castleIndex; i++)
    {
        xPos = castleLocations[i][0];
        yPos = castleLocations[i][1];
        
        if (i < NUM_CONTROL_POINTS)
            map[xPos][yPos].terrain = -scrIRandomRange(RANDOM_TERRAIN_START, RANDOM_TERRAIN_STOP);
        else
            map[xPos][yPos].terrain = CASTLE_NEUTRAL;
    }
    
    var _numMountains;
    
    if (NUM_MOUNTAINS == 9)
        _numMountains = scrIRandomRange(0, 8);
    else
        _numMountains = NUM_MOUNTAINS;
    
    for (var i = 0; i < _numMountains; i++)
    {
        do
        {
            xPos = scrIRandomRange(0, GRID_X_NUM - 1);
            yPos = scrIRandomRange(0, GRID_Y_NUM - 1);
        }
        until (!map[xPos][yPos].owner && abs(map[xPos][yPos].terrain) != MOUNTAIN && map[xPos][yPos].terrain != CASTLE && map[xPos][yPos].terrain != CASTLE_P1 && map[xPos][yPos].terrain != CASTLE_P2);
        
        map[xPos][yPos].terrain = sign(map[xPos][yPos].terrain) * MOUNTAIN;
    }
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            var loc = map[i][j];
            
            if (loc.terrain >= RANDOM_TERRAIN_START)
                loc.terrain = scrIRandomRange(RANDOM_TERRAIN_START, RANDOM_TERRAIN_STOP);
        }
    }
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            var loc = map[i][j];
            
            if (loc.terrain != CASTLE_NEUTRAL && loc.terrain != CASTLE_P1 && loc.terrain != CASTLE_P2)
            {
                if (abs(loc.terrain) == FOREST)
                    loc.resources[SEEDS] = RES_MAP[SEEDS];
                
                if (loc.terrain == BONES)
                    loc.resources[FOSSILS] = RES_MAP[FOSSILS];
                
                if (loc.terrain == -BONES)
                {
                    var bonusType = scrChoose(0, 1);
                    
                    if (bonusType == 0)
                        loc.resources[SEEDS] = RES_MAP[SEEDS];
                    
                    if (bonusType == 1)
                        loc.resources[WORKERS] = RES_MAP[WORKERS];
                }
                
                if (abs(loc.terrain) == GRASS)
                    loc.resources[WORKERS] = RES_MAP[WORKERS];
                
                if (abs(loc.terrain) == ROCKS || abs(loc.terrain) == CHASM)
                {
                    var whichRes = scrIRandomRange(0, NUM_RESOURCES - 1);
                    
                    if (loc.terrain < 0 && whichRes == FOSSILS)
                        whichRes = scrChoose(SEEDS, WORKERS);
                    
                    loc.resources[whichRes] = RES_MAP[whichRes];
                }
                
                if (loc.terrain == MOUNTAIN)
                {
                    var bonusType = scrChoose(0, 1, 2);
                    
                    if (bonusType == 0)
                    {
                        loc.resources[SEEDS] = RES_MAP[SEEDS];
                        loc.resources[FOSSILS] = RES_MAP[FOSSILS];
                    }
                    
                    if (bonusType == 1)
                    {
                        loc.resources[SEEDS] = RES_MAP[SEEDS];
                        loc.resources[WORKERS] = RES_MAP[WORKERS];
                    }
                    
                    if (bonusType == 2)
                    {
                        loc.resources[FOSSILS] = RES_MAP[FOSSILS];
                        loc.resources[WORKERS] = RES_MAP[WORKERS];
                    }
                }
                
                if (loc.terrain == -MOUNTAIN)
                {
                    var bonusType = scrChoose(0, 1);
                    
                    if (bonusType == 0)
                        loc.resources[SEEDS] = RES_MAP[SEEDS];
                    
                    if (bonusType == 1)
                        loc.resources[WORKERS] = RES_MAP[WORKERS];
                }
            }
        }
    }
    
    var reps = 0;
    
    do
    {
        xPos = scrIRandomRange(0, GRID_X_NUM - 1);
        yPos = scrIRandomRange(0, GRID_Y_NUM - 1);
        openSpot = true;
        var loc = map[xPos][yPos];
        
        if (loc.terrain <= 2)
            openSpot = false;
        
        if ((abs(xPos - startX1) + abs(yPos - startY1)) <= 2)
            openSpot = false;
        
        if ((abs(xPos - startX2) + abs(yPos - startY2)) <= 2)
            openSpot = false;
        
        if (reps < 100)
        {
            for (var i = 0; i < array_length(castleLocations); i++)
            {
                if ((abs(xPos - castleLocations[i][0]) + abs(yPos - castleLocations[i][1])) == 1)
                    openSpot = false;
            }
        }
        
        reps++;
        
        if (reps >= 150)
        {
            seventhFlagTimer = -1;
            break;
        }
    }
    until (openSpot);
    
    seventhFlagX = xPos;
    seventhFlagY = yPos;
    resources[1][SEEDS] = STARTING_SEEDS + ((player == 2) * SECOND_PLAYER_EXTRA_SEEDS);
    resources[1][FOSSILS] = STARTING_FOSSILS;
    resources[1][WORKERS] = STARTING_WORKERS;
    p1Base.units[SOLDIERS] = STARTING_SOLDIERS;
    p1Base.buildings[TREE] = true;
    p1Base.buildings[NEST] = true;
    resources[2][SEEDS] = STARTING_SEEDS + ((player == 1) * SECOND_PLAYER_EXTRA_SEEDS);
    resources[2][FOSSILS] = STARTING_FOSSILS;
    resources[2][WORKERS] = STARTING_WORKERS;
    p2Base.units[SOLDIERS] = STARTING_SOLDIERS + SECOND_PLAYER_EXTRA_SOLDIERS;
    p2Base.buildings[TREE] = true;
    p2Base.buildings[NEST] = true;
    
    if (numPlayers == 1)
    {
        resources[2][SEEDS] += AI_EXTRA_SEEDS;
        
        for (var k = 0; k < NUM_UNITS; k++)
            p2Base.units[k] += AI_EXTRA_UNITS[k];
        
        if (AI_EXTRA_CASTLE)
        {
            var shortestDistance = 10;
            var closestCastleX = -1;
            var closestCastleY = -1;
            var i = GRID_X_NUM - 1;
            
            while (i >= 0)
            {
                var j = GRID_Y_NUM - 1;
                
                while (j >= 0)
                {
                    if (map[i][j].terrain <= CASTLE_NEUTRAL)
                    {
                        var dist = abs(i - startX2) + abs(j - startY2);
                        
                        if (dist < shortestDistance)
                        {
                            shortestDistance = dist;
                            closestCastleX = i;
                            closestCastleY = j;
                        }
                    }
                    
                    j--;
                }
                
                i--;
            }
            
            var extraBase = map[closestCastleX][closestCastleY];
            extraBase.terrain = 2;
            extraBase.owner = 2;
            
            for (var r = 0; r < NUM_RESOURCES; r++)
                extraBase.resources[r] = 0;
            
            for (i = 0; i < NUM_UNITS; i++)
                extraBase.units[i] = p2Base.units[i];
        }
        
        if (AI_EXTRA_BLESSING)
        {
            AI_EXTRA_BLESSING = scrIRandomRange(0, NUM_GODS - 1);
            var a = scrIRandomRange(0, 2);
            scr50_LoadAction(2, AI_EXTRA_BLESSING, a, 1);
            godPower[2][AI_EXTRA_BLESSING] += 2;
            godUpgrades[2][AI_EXTRA_BLESSING] += 1;
        }
    }
}

if (subState == 1)
{
    if (fire2pressed || aiVersus)
        subState = 2;
}

if (subState == 2)
{
    if (stateTimer++ >= 30)
    {
        scrSfx(soundMissionStart, 10);
        
        if (numPlayers == 1 || !fogOfWar)
            futureState = STATE_START_TURN;
        else
            futureState = STATE_FOG_WARNING;
    }
}
