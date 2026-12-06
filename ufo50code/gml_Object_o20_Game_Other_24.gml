if (subState == 0)
{
    subState = 1;
    var playerDied = true;
    
    with (o20_Hunter)
    {
        if (controller == other.cp)
            playerDied = false;
    }
    
    if (playerDied)
    {
        var str1 = scrStringExt("self_destruct", cp + 1, 24, 0);
        var str2 = scrStringExt("no_kills", 0, 24, 0);
        scrMessageSet(str1 + global.CARRIAGE_RETURN + str2);
        msgInputs = false;
        stateTimer = -160;
        points[cp] -= newKills;
        newKillTimer = 0;
        newKills = 0;
        killThisTurn = false;
    }
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer >= 64)
    {
        lastTurnTreasure[cp] = treasure[cp];
        cp = !cp;
        turns++;
        actions = ACTIONS_PER_TURN;
        newKillTimer = 0;
        justMadeHandoff = true;
        upgradeNotice2P = false;
        var hunterExists = false;
        
        with (o20_Hunter)
        {
            if (controller == other.cp)
                hunterExists = true;
        }
        
        if (!hunterExists)
        {
            var lps = 0;
            var xPos, yPos, farEnough;
            
            do
            {
                lps++;
                
                if (lps >= 200)
                {
                    stateTimer = 0;
                    exit;
                }
                
                xPos = scrIRandomRange(0, 5);
                yPos = scrIRandomRange(0, 4);
                var dist = point_distance(xPos, yPos, playerX[!cp], playerY[!cp]);
                
                if (dist >= 3.5)
                    farEnough = true;
                else
                    farEnough = false;
            }
            until (scr20_GetBoardCount(PIECE_TREASURE, xPos, yPos) == 0 && scr20_GetBoardCount(PIECE_ANTI_TREASURE, xPos, yPos) == 0 && scr20_GetBoardCount(PIECE_PLAYER, xPos, yPos) == 0 && scr20_GetBoardCount(PIECE_ENEMY, xPos, yPos) == 0 && scr20_GetBoardCount(PIECE_HOLE, xPos, yPos) == 0 && (farEnough || lps >= 100));
            
            var newPlayer = instance_create(0, 0, o20_Hunter);
            
            with (newPlayer)
                controller = other.cp;
            
            playerX[cp] = xPos;
            playerY[cp] = yPos;
            
            if (scr20_GetBoardCount(PIECE_WALL, xPos, yPos) == 0)
                instance_create(LEFT_X + (DELTA_X * xPos), TOP_Y + (DELTA_Y * yPos), o20_EnemyAppear);
            else
                instance_create(LEFT_X + (DELTA_X * xPos), (TOP_Y + (DELTA_Y * yPos)) - 8, o20_EnemyAppear);
            
            scrSfx(soundEnemyAppear, 50);
        }
        
        with (o20_Hunter)
        {
            if (controller == other.cp)
                isFlickering = true;
        }
        
        futureState = STATE_CARD_SELECT;
    }
}
