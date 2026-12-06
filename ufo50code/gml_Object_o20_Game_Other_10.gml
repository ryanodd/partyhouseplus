if (subState == 0)
{
    if (job > 0 && numPlayers == 1 && !skipStreakMenu)
    {
        stateTimer++;
        
        if (holdRight)
            metaCounter++;
        else
            metaCounter = 0;
        
        if (pressUp || pressDown || fire2pressed)
            scrSfx(soundNaviC, 20);
        
        if (pressUp || pressDown)
            configY = !configY;
        
        if (fire2pressed)
        {
            if (configY == 0)
                practiceMode = false;
            else
                practiceMode = true;
            
            subState = 1;
        }
    }
    else
    {
        subState = 1;
    }
}

if (subState == 1)
{
    job++;
    
    if (job == 1)
        scrResetSpeedRun();
    
    with (o20_Treasure)
        instance_destroy();
    
    with (o20_AntiTreasure)
        instance_destroy();
    
    with (o20_Wall)
        instance_destroy();
    
    with (o20_Hole)
        instance_destroy();
    
    with (o20_Enemy)
        instance_destroy();
    
    with (o20_Spray)
        instance_destroy();
    
    with (o20_Hunter)
        instance_destroy();
    
    with (o20_Card)
        instance_destroy();
    
    for (var p = 0; p < 2; p++)
    {
        treasure[p] = 0;
        lastTurnTreasure[p] = 0;
        points[p] = 0;
        poweredUp[p] = false;
        superShot[p] = false;
        traversing[p] = false;
        aiming[p] = false;
    }
    
    cp = 0;
    actions = ACTIONS_PER_TURN - 1;
    turns = 1;
    replenishing = false;
    changedElevation = false;
    killThisTurn = false;
    extinctionHappened = false;
    enemySpawnCount = 5;
    explosions = false;
    explodeCount = 0;
    endCondition = 0;
    justStartedLevel = true;
    taughtAboutEggs = false;
    taughtHowToUpgrade = false;
    gaveTimeWarning = false;
    justMadeHandoff = false;
    upgradeNotice2P = false;
    triggeredMetaMessage = false;
    
    if (job <= 3)
        TURN_MAX = 10;
    else if (job <= 6)
        TURN_MAX = 9;
    else
        TURN_MAX = 8;
    
    if (randSeed > 0)
        rng_seed(randSeed + (job * 61));
    
    deck = false;
    
    if (global.cheatID == 1)
    {
        for (var p = 0; p < 2; p++)
        {
            deck[p][0] = scr20_CreateCard(scrChoose("RUN", "HOP"));
            deck[p][1] = scr20_CreateCard(scrChoose("RUN", "HOP", "SHOOT", "LOB"));
            deck[p][2] = scr20_CreateCard(scrChoose("RUN", "HOP", "SHOOT", "LOB"));
            deck[p][3] = scr20_CreateCard(scrChoose("RUN", "HOP", "SHOOT", "LOB"));
            deck[p][4] = scr20_CreateCard(scrChoose("RUN", "HOP", "SHOOT", "LOB"));
            deck[p][5] = scr20_CreateCard(scrChoose("RUN", "HOP", "SHOOT", "LOB"));
            deck[p][6] = scr20_CreateCard(scrChoose("RUN", "HOP", "SHOOT", "LOB"));
            deck[p][7] = scr20_CreateCard("REST");
        }
    }
    else
    {
        for (var p = 0; p < 2; p++)
        {
            deck[p][0] = scr20_CreateCard("RUN");
            deck[p][1] = scr20_CreateCard("RUN");
            deck[p][2] = scr20_CreateCard("RUN");
            deck[p][3] = scr20_CreateCard("RUN");
            deck[p][4] = scr20_CreateCard("HOP");
            deck[p][5] = scr20_CreateCard("SHOOT");
            deck[p][6] = scr20_CreateCard("LOB");
            deck[p][7] = scr20_CreateCard("REST");
        }
    }
    
    var helpsAgainstWalls;
    
    do
    {
        helpsAgainstWalls = false;
        store = false;
        
        for (i = 0; i < STORE_TOTAL_CARDS; i++)
        {
            var randomCard;
            
            while (true)
            {
                do
                {
                    if (global.cheatID == 1)
                        randomCard = scr20_CreateRandomCard(-1, numPlayers);
                    else if (i < STORE_L1_CARDS)
                        randomCard = scr20_CreateRandomCard(1, numPlayers);
                    else
                        randomCard = scr20_CreateRandomCard(2, numPlayers);
                }
                until (verify(randomCard));
                
                if (scr20_CardInStore(randomCard.name))
                {
                    with (randomCard)
                        instance_destroy();
                }
                else if (randomCard.name == prevLevel2Card[0] || randomCard.name == prevLevel2Card[1] || randomCard.name == prevLevel2Card[2])
                {
                    with (randomCard)
                        instance_destroy();
                }
                else if (randomCard.name == "ZOOM" && scr20_CardInStore("DASH"))
                {
                    with (randomCard)
                        instance_destroy();
                }
                else if (randomCard.name == "ZOOM" && scr20_CardInStore("SPRINT"))
                {
                    with (randomCard)
                        instance_destroy();
                }
                else if (randomCard.name == "VAULT" && scr20_CardInStore("JUMP"))
                {
                    with (randomCard)
                        instance_destroy();
                }
                else if (randomCard.name == "ANNIHILATE" && scr20_CardInStore("BLAST"))
                {
                    with (randomCard)
                        instance_destroy();
                }
                else if (randomCard.name == "ANNIHILATE" && scr20_CardInStore("SNIPE"))
                {
                    with (randomCard)
                        instance_destroy();
                }
                else if (randomCard.name == "LAUNCH" && scr20_CardInStore("THROW"))
                {
                    with (randomCard)
                        instance_destroy();
                }
                else if (randomCard.name == "INVERT" && scr20_CardInStore("SHIFT"))
                {
                    with (randomCard)
                        instance_destroy();
                }
                else if (randomCard.name == "REPLENISH" && scr20_CardInStore("RESUPPLY"))
                {
                    with (randomCard)
                        instance_destroy();
                }
                else if (randomCard.name == "AIM" && !scr20_CardInStore("BLAST") && !scr20_CardInStore("SNIPE"))
                {
                    with (randomCard)
                        instance_destroy();
                }
                else
                {
                    break;
                }
            }
            
            store[i] = randomCard;
            
            with (randomCard)
            {
                if (name == "THROW")
                    helpsAgainstWalls = true;
                
                if (name == "LAUNCH")
                    helpsAgainstWalls = true;
                
                if (name == "SHIFT")
                    helpsAgainstWalls = true;
                
                if (name == "INVERT")
                    helpsAgainstWalls = true;
                
                if (name == "SCATTER")
                    helpsAgainstWalls = true;
                
                if (name == "AIM")
                    helpsAgainstWalls = true;
                
                if (name == "BOMBARD")
                    helpsAgainstWalls = true;
                
                if (name == "RADIATE")
                    helpsAgainstWalls = true;
            }
        }
    }
    until (helpsAgainstWalls);
    
    for (i = 0; i < (STORE_TOTAL_CARDS - 1); i++)
    {
        var minIndex = i;
        var minPrice = store[i].cost;
        
        for (var j = i; j < STORE_TOTAL_CARDS; j++)
        {
            if (store[j].cost < minPrice)
            {
                minIndex = j;
                minPrice = store[j].cost;
            }
        }
        
        var swapBuffer = store[minIndex];
        store[minIndex] = store[i];
        store[i] = swapBuffer;
    }
    
    prevLevel2Card[0] = store[5].name;
    prevLevel2Card[1] = store[6].name;
    prevLevel2Card[2] = store[7].name;
    enemyTypes = false;
    enemyTypes[PURPLE] = ENEMY_BABY;
    enemyTypes[ORANGE] = ENEMY_BABY;
    enemyTypes[BLUE] = ENEMY_BABY;
    enemyPowers = false;
    
    do
        enemyPowers[PURPLE] = scrChoose(POWER_ARMOR, POWER_HOLES);
    until (enemyPowers[PURPLE] != prevEnemyPowers[PURPLE]);
    
    do
        enemyPowers[ORANGE] = scrChoose(POWER_SHARDS, POWER_BODYGUARDS);
    until (enemyPowers[ORANGE] != prevEnemyPowers[ORANGE]);
    
    do
        enemyPowers[BLUE] = scrChoose(POWER_PLATFORMS, POWER_ANTI_TREASURE);
    until (enemyPowers[BLUE] != prevEnemyPowers[BLUE]);
    
    prevEnemyPowers = false;
    prevEnemyPowers[PURPLE] = enemyPowers[PURPLE];
    prevEnemyPowers[ORANGE] = enemyPowers[ORANGE];
    prevEnemyPowers[BLUE] = enemyPowers[BLUE];
    var _evolvedFamily;
    
    if (job > 9)
    {
        _evolvedFamily = scrIRandomRange(1, 3);
        enemyTypes[_evolvedFamily] = ENEMY_ADULT;
    }
    
    if (job > 12)
    {
        var _evolvedFamily2;
        
        do
            _evolvedFamily2 = scrIRandomRange(1, 3);
        until (_evolvedFamily2 != _evolvedFamily);
        
        enemyTypes[_evolvedFamily2] = ENEMY_ADULT;
        var _extinctFamily;
        
        do
            _extinctFamily = scrIRandomRange(1, 3);
        until (_extinctFamily != _evolvedFamily && _extinctFamily != _evolvedFamily2);
        
        enemyTypes[_extinctFamily] = ENEMY_EXTINCT;
    }
    
    var levelType = job % 3;
    
    if (levelType == 0)
        levelType = 3;
    
    for (i = 0; i < 6; i++)
    {
        for (var j = 0; j < 5; j++)
        {
            var tile = tile_layer_find(1000000, 128 + (32 * i), 32 + (32 * j));
            tile_set_region(tile, 0 + (32 * (levelType - 1)), 0, 32, 32);
        }
    }
    
    var newPlayer = instance_create(0, 0, o20_Hunter);
    newPlayer.controller = 0;
    playerX[0] = scrIRandomRange(0, 5);
    playerY[0] = scrIRandomRange(0, 4);
    
    if (numPlayers == 2)
    {
        newPlayer = instance_create(0, 0, o20_Hunter);
        newPlayer.controller = 1;
        playerX[1] = 5 - playerX[0];
        playerY[1] = 4 - playerY[0];
    }
    
    var addWalls;
    
    if (levelType == 1)
    {
        addWalls = scrChoose(1, 2);
        holeMinimum = 1;
    }
    else if (levelType == 2)
    {
        addWalls = scrChoose(1, 2);
        holeMinimum = 2;
    }
    else
    {
        addWalls = 4;
        holeMinimum = 1;
    }
    
    var i = 0;
    
    while (i < 4)
    {
        var j = 0;
        
        while (j <= 2)
        {
            var lps = 0;
            
            while (true)
            {
                var xOffset = scrIRandomRange(0, 2);
                var yOffset = scrIRandomRange(0, 2);
                var wallX = i + xOffset;
                var wallY = j + yOffset;
                var wallID = scr20_CreateBoard(PIECE_WALL, wallX, wallY);
                
                if (verify(wallID))
                {
                    wallID.image_speed = 0;
                    wallID.image_index = 3;
                    break;
                }
                
                lps++;
                
                if (lps >= 100)
                    break;
            }
            
            j = j + 2;
        }
        
        i = i + 3;
    }
    
    repeat (addWalls)
    {
        var lps = 0;
        
        while (true)
        {
            var wallX = scrIRandomRange(0, 5);
            var wallY = scrIRandomRange(0, 4);
            var wallID = scr20_CreateBoard(PIECE_WALL, wallX, wallY);
            
            if (verify(wallID))
            {
                wallID.image_speed = 0;
                wallID.image_index = 3;
                break;
            }
            
            lps++;
            
            if (lps >= 100)
                break;
        }
    }
    
    repeat (holeMinimum)
    {
        var lps = 0;
        
        while (true)
        {
            var holeX = scrIRandomRange(0, 5);
            var holeY = scrIRandomRange(0, 4);
            
            if (verify(scr20_CreateBoard(PIECE_HOLE, holeX, holeY)))
                break;
            
            lps++;
            
            if (lps >= 100)
                break;
        }
    }
    
    if (numPlayers == 1 && !practiceMode)
    {
        midJob = true;
        
        if (job > 1)
            scrSaveGame(0);
    }
    
    if (global.cheatID != 4)
    {
        subState = 99;
        stateTimer = 0;
        exit;
    }
    else
    {
        subState = 2;
    }
}

if (subState == 2)
{
    stateTimer++;
    
    if (pressUp || pressDown || pressRight || pressLeft || fire1pressed || fire2pressed)
        scrSfx(soundNaviC, 20);
    
    if (pressUp)
        configY--;
    
    if (pressDown)
        configY++;
    
    if (configY < 0)
        configY = 2;
    
    if (configY > 2)
        configY = 0;
    
    if (configY == 0)
    {
        if (pressRight || fire2pressed)
            POINT_GOAL_2P += 5;
        
        if (pressLeft || fire1pressed)
            POINT_GOAL_2P -= 5;
        
        if (POINT_GOAL_2P > POINT_GOAL_2P_MAX)
            POINT_GOAL_2P = POINT_GOAL_2P_MIN;
        
        if (POINT_GOAL_2P < POINT_GOAL_2P_MIN)
            POINT_GOAL_2P = POINT_GOAL_2P_MAX;
    }
    
    if (configY == 1)
    {
        if (pressRight || fire2pressed)
            ACTIONS_PER_TURN++;
        
        if (pressLeft || fire1pressed)
            ACTIONS_PER_TURN--;
        
        if (ACTIONS_PER_TURN > ACTIONS_PER_TURN_MAX)
            ACTIONS_PER_TURN = ACTIONS_PER_TURN_MIN;
        
        if (ACTIONS_PER_TURN < ACTIONS_PER_TURN_MIN)
            ACTIONS_PER_TURN = ACTIONS_PER_TURN_MAX;
    }
    
    if (configY == 2)
    {
        if (fire2pressed)
        {
            cp = scrChoose(0, 1);
            actions = ACTIONS_PER_TURN - 1;
            scrSfx(soundSelectC, 30);
            subState = 99;
            stateTimer = 0;
            exit;
        }
    }
}

if (subState == 99)
{
    if (stateTimer++ >= 24)
        futureState = STATE_PLACE_TREASURES;
}
