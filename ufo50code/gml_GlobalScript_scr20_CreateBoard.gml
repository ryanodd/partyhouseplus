function scr20_CreateBoard(arg0, arg1, arg2)
{
    if (!scr20_OnBoard(arg1, arg2))
        return -4;
    
    if (arg0 == PIECE_WALL)
    {
        var effectHere = instance_position(LEFT_X + (DELTA_X * arg1) + 16, TOP_Y + (DELTA_Y * arg2) + 16, oEffect);
        
        with (effectHere)
            instance_destroy();
        
        if (scr20_GetBoardCount(PIECE_WALL, arg1, arg2) == 0)
        {
            var holeHere = scr20_GetBoardID(PIECE_HOLE, arg1, arg2);
            
            if (verify(holeHere))
                scr20_DeleteBoard(PIECE_HOLE, arg1, arg2);
            
            var wallID = instance_create(LEFT_X + (DELTA_X * arg1), TOP_Y + (DELTA_Y * arg2), o20_Wall);
            
            with (wallID)
            {
                xPos = arg1;
                yPos = arg2;
            }
            
            return wallID;
        }
    }
    
    if (arg0 == PIECE_HOLE)
    {
        if (scr20_GetBoardCount(PIECE_HOLE, arg1, arg2) == 0 && scr20_GetBoardCount(PIECE_PLAYER, arg1, arg2) == 0)
        {
            var antiTreasureHere = scr20_GetBoardID(PIECE_ANTI_TREASURE, arg1, arg2);
            
            with (antiTreasureHere)
                instance_destroy();
            
            var wallHere = scr20_GetBoardID(PIECE_WALL, arg1, arg2);
            
            with (wallHere)
                instance_destroy();
            
            var sprayHere = scr20_GetBoardID(PIECE_SPRAY, arg1, arg2);
            
            with (sprayHere)
                instance_destroy();
            
            var holeID = instance_create(LEFT_X + (DELTA_X * arg1), TOP_Y + (DELTA_Y * arg2), o20_Hole);
            
            with (holeID)
            {
                xPos = arg1;
                yPos = arg2;
            }
            
            return holeID;
        }
    }
    
    if (arg0 == PIECE_TREASURE)
    {
        if (scr20_GetBoardCount(PIECE_ENEMY, arg1, arg2) == 0 && scr20_GetBoardCount(PIECE_PLAYER, arg1, arg2) == 0)
        {
            var antiTreasureThere = scr20_GetBoardID(PIECE_ANTI_TREASURE, arg1, arg2);
            var treasureAlreadyThere = scr20_GetBoardID(PIECE_TREASURE, arg1, arg2);
            
            if (verify(antiTreasureThere))
            {
                antiTreasureThere.count++;
                
                if (antiTreasureThere.count >= ENERGY_THRESHOLD)
                {
                    antiTreasureThere.count = ENERGY_THRESHOLD;
                    antiTreasureThere.antiVortex = 120;
                    
                    with (o20_Game)
                        scrSfx(soundEnergyOverflow, 80);
                }
                
                return antiTreasureThere;
            }
            else if (verify(treasureAlreadyThere))
            {
                treasureAlreadyThere.count++;
                return treasureAlreadyThere;
            }
            else
            {
                var treasureID = instance_create(LEFT_X + (DELTA_X * arg1), TOP_Y + (DELTA_Y * arg2), o20_Treasure);
                
                with (treasureID)
                {
                    xPos = arg1;
                    yPos = arg2;
                    image_speed = 0;
                }
                
                return treasureID;
            }
        }
    }
    
    if (arg0 == PIECE_ANTI_TREASURE)
    {
        if (scr20_GetBoardCount(PIECE_ENEMY, arg1, arg2) == 0 && scr20_GetBoardCount(PIECE_PLAYER, arg1, arg2) == 0)
        {
            var treasureThere = scr20_GetBoardID(PIECE_ANTI_TREASURE, arg1, arg2);
            
            if (verify(treasureThere))
            {
                treasureThere.count++;
                
                if (treasureThere.count >= ENERGY_THRESHOLD)
                {
                    treasureThere.count = ENERGY_THRESHOLD;
                    treasureThere.antiVortex = 120;
                    
                    with (o20_Game)
                        scrSfx(soundEnergyOverflow, 80);
                }
                
                return treasureThere;
            }
            else
            {
                var treasureID = instance_create(LEFT_X + (DELTA_X * arg1), TOP_Y + (DELTA_Y * arg2), o20_AntiTreasure);
                
                with (treasureID)
                {
                    xPos = arg1;
                    yPos = arg2;
                    image_speed = 0;
                }
                
                return treasureID;
            }
        }
    }
    
    if (arg0 == PIECE_ENEMY || arg0 == PIECE_ENEMY_FLYING)
    {
        if (scr20_GetBoardCount(PIECE_TREASURE, arg1, arg2) == 0 && scr20_GetBoardCount(PIECE_ANTI_TREASURE, arg1, arg2) == 0 && scr20_GetBoardCount(PIECE_PLAYER, arg1, arg2) == 0 && scr20_GetBoardCount(PIECE_ENEMY, arg1, arg2) == 0 && scr20_GetBoardCount(PIECE_SPRAY, arg1, arg2) == 0 && (scr20_GetBoardCount(PIECE_HOLE, arg1, arg2) == 0 || arg0 == PIECE_ENEMY_FLYING))
        {
            var enemyID = instance_create(LEFT_X + (DELTA_X * arg1), TOP_Y + (DELTA_Y * arg2), o20_Enemy);
            
            with (enemyID)
            {
                xPos = arg1;
                yPos = arg2;
            }
            
            return enemyID;
        }
    }
    
    if (arg0 == PIECE_SPRAY)
    {
        if (scr20_GetBoardCount(PIECE_HOLE, arg1, arg2) == 0 && scr20_GetBoardCount(PIECE_SPRAY, arg1, arg2) == 0)
        {
            var sprayID = instance_create(LEFT_X + (DELTA_X * arg1), TOP_Y + (DELTA_Y * arg2), o20_Spray);
            
            with (sprayID)
            {
                xPos = arg1;
                yPos = arg2;
            }
            
            return sprayID;
        }
    }
    
    return -4;
}
