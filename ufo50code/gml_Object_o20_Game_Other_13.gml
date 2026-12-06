if (numPlayers == 1)
{
    var killsNeeded = POINT_GOAL - points[cp];
    
    if (killsNeeded > 10)
        killsNeeded = 10;
    
    if (turns == TURN_MAX)
        enemySpawnCount = max(8, killsNeeded);
    else if (turns == (TURN_MAX - 1))
        enemySpawnCount = max(6, killsNeeded - 2);
    else
        enemySpawnCount = 5;
}
else if (numPlayers == 2)
{
    enemySpawnCount = 5;
}

if (subState == 0)
{
    if (instance_number(o20_EnemyAppear) == 0)
    {
        var currEnemyCount = 0;
        
        with (o20_Enemy)
        {
            if (level >= ENEMY_BABY && level <= ENEMY_QUEEN)
                currEnemyCount++;
        }
        
        if (currEnemyCount >= enemySpawnCount)
        {
            var areEggs = false;
            
            with (o20_Enemy)
            {
                if (level == ENEMY_EGG && !other.taughtAboutEggs)
                {
                    areEggs = true;
                    other.taughtAboutEggs = true;
                }
            }
            
            if (areEggs)
            {
                scrMessageSet(scrStringExt("egg_warning", 0, 24, 0));
                msgInputs = false;
            }
            
            scr20_EnemyFXOngoing();
            selectorX[cp] = 0;
            subState = 1;
            stateTimer = 0;
            exit;
        }
        
        var lps = 0;
        var lps2 = 0;
        var enemyID, enemyLevel, enemyFamily, enemyX, enemyY;
        
        do
        {
            lps++;
            
            if (lps > 30)
            {
                lps = 0;
                stateTimer++;
                
                if (stateTimer > 4)
                    stateTimer = 0;
                
                lps2++;
                
                if (lps2 > 50)
                {
                    subState = 1;
                    stateTimer = 0;
                    exit;
                }
            }
            else if (stateTimer == 0)
            {
                var r = scrIRandomRange(0, 7);
                enemyX = QUAD_1[r][1];
                enemyY = QUAD_1[r][2];
            }
            else if (stateTimer == 1)
            {
                var r = scrIRandomRange(0, 6);
                enemyX = QUAD_2[r][1];
                enemyY = QUAD_2[r][2];
            }
            else if (stateTimer == 2)
            {
                var r = scrIRandomRange(0, 6);
                enemyX = QUAD_3[r][1];
                enemyY = QUAD_3[r][2];
            }
            else if (stateTimer == 3)
            {
                var r = scrIRandomRange(0, 7);
                enemyX = QUAD_4[r][1];
                enemyY = QUAD_4[r][2];
            }
            else if (stateTimer == 4)
            {
                enemyX = scrIRandomRange(0, 5);
                enemyY = scrIRandomRange(0, 4);
            }
            
            do
            {
                enemyFamily = scrIRandomRange(1, 3);
                enemyLevel = enemyTypes[enemyFamily];
            }
            until (enemyLevel != ENEMY_EXTINCT && (enemyPowers[enemyFamily] != POWER_HOLES || instance_number(o20_Hole) < HOLE_MAX));
            
            enemyID = scr20_CreateBoard(PIECE_ENEMY, enemyX, enemyY);
        }
        until (verify(enemyID));
        
        with (enemyID)
        {
            level = enemyLevel;
            family = enemyFamily;
            myPower = other.enemyPowers[enemyFamily];
        }
        
        scr20_EnemyFXOneshot(enemyID);
        
        if (scr20_GetBoardCount(PIECE_WALL, enemyX, enemyY) == 0)
            instance_create(enemyID.x, enemyID.y, o20_EnemyAppear);
        else
            instance_create(enemyID.x, enemyID.y - 8, o20_EnemyAppear);
        
        scrSfx(soundEnemyAppear, 50);
        stateTimer++;
        
        if (stateTimer > 4)
            stateTimer = 0;
    }
}

if (subState == 1)
{
    if (stateTimer++ >= 24 || global.attractMode)
    {
        if (numPlayers == 2 && actions == 0)
            futureState = STATE_PLAYER_HANDOFF;
        else
            futureState = STATE_CARD_SELECT;
        
        exit;
    }
}
