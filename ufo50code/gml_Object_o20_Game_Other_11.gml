if (tStinger != -1)
{
    if (tStinger == 0)
        scrBGM(bgm20_stingStart, false);
    
    if (tStinger++ >= 180 || inRecordOrPlayback())
        tStinger = -1;
    
    exit;
}

if (instance_number(o20_TreasureFalling) == 0 && instance_number(o20_TreasureDownHole) == 0)
{
    var lps = 0;
    
    if (subState > 0)
    {
        var treasureToBlow = -4;
        
        with (o20_Treasure)
        {
            if (count >= ENERGY_THRESHOLD)
                treasureToBlow = id;
        }
        
        if (verify(treasureToBlow))
        {
            scrSfx(soundEnergyOverflow, 60);
            explosions[explodeCount] = treasureToBlow;
            futureState = STATE_EXPLODING;
            exit;
        }
    }
    
    if (subState == 4)
    {
        if (!replenishing)
            futureState = STATE_ENEMY_EVOLVE;
        else
            futureState = STATE_CARD_COMPLETE;
        
        exit;
    }
    
    var treasureX, treasureY;
    
    do
    {
        treasureX = -1;
        treasureY = -1;
        
        if (subState == 0)
        {
            var r = scrIRandomRange(0, 7);
            treasureX = QUAD_1[r][1];
            treasureY = QUAD_1[r][2];
        }
        else if (subState == 1)
        {
            var r = scrIRandomRange(0, 6);
            treasureX = QUAD_2[r][1];
            treasureY = QUAD_2[r][2];
        }
        else if (subState == 2)
        {
            var r = scrIRandomRange(0, 6);
            treasureX = QUAD_3[r][1];
            treasureY = QUAD_3[r][2];
        }
        else if (subState == 3)
        {
            var r = scrIRandomRange(0, 7);
            treasureX = QUAD_4[r][1];
            treasureY = QUAD_4[r][2];
        }
        
        lps++;
        
        if (lps > 30)
            break;
    }
    until (scr20_GetBoardCount(PIECE_ENEMY, treasureX, treasureY) == 0 && scr20_GetBoardCount(PIECE_PLAYER, treasureX, treasureY) == 0 && (instance_number(o20_Hole) > holeMinimum || scr20_GetBoardCount(PIECE_HOLE, treasureX, treasureY) == 0));
    
    scrSfx(soundDrop, 15);
    var treasureID = instance_create(LEFT_X + (DELTA_X * treasureX), -32, o20_TreasureFalling);
    
    with (treasureID)
    {
        targetX = LEFT_X + (DELTA_X * treasureX);
        targetY = TOP_Y + (DELTA_Y * treasureY);
        
        if (scr20_GetBoardCount(PIECE_WALL, treasureX, treasureY) > 0)
            targetY -= 8;
        
        xPos = treasureX;
        yPos = treasureY;
        y = targetY - 160;
    }
    
    subState++;
}
