function scr20_GetBoardCount(arg0, arg1, arg2)
{
    var objectCount = 0;
    
    if (arg0 == PIECE_PLAYER)
    {
        with (o20_Game)
        {
            for (var p = 0; p < 2; p++)
            {
                if (arg1 == playerX[p] && arg2 == playerY[p])
                    objectCount++;
            }
        }
    }
    
    if (arg0 == PIECE_OPPONENT)
    {
        with (o20_Game)
        {
            if (arg1 == playerX[!cp] && arg2 == playerY[!cp])
                objectCount++;
        }
    }
    
    if (arg0 == PIECE_ENEMY)
    {
        for (var i = 0; i < instance_number(o20_Enemy); i += 1)
        {
            var objectID = instance_find(o20_Enemy, i);
            
            with (objectID)
            {
                if (xPos == arg1 && yPos == arg2)
                    objectCount++;
            }
        }
    }
    
    if (arg0 == PIECE_WALL)
    {
        for (var i = 0; i < instance_number(o20_Wall); i += 1)
        {
            var objectID = instance_find(o20_Wall, i);
            
            with (objectID)
            {
                if (xPos == arg1 && yPos == arg2)
                    objectCount++;
            }
        }
    }
    
    if (arg0 == PIECE_HOLE)
    {
        for (var i = 0; i < instance_number(o20_Hole); i += 1)
        {
            var objectID = instance_find(o20_Hole, i);
            
            with (objectID)
            {
                if (xPos == arg1 && yPos == arg2)
                    objectCount++;
            }
        }
    }
    
    if (arg0 == PIECE_TREASURE)
    {
        for (var i = 0; i < instance_number(o20_Treasure); i += 1)
        {
            var objectID = instance_find(o20_Treasure, i);
            
            with (objectID)
            {
                if (xPos == arg1 && yPos == arg2)
                    objectCount += count;
            }
        }
    }
    
    if (arg0 == PIECE_ANTI_TREASURE)
    {
        for (var i = 0; i < instance_number(o20_AntiTreasure); i += 1)
        {
            var objectID = instance_find(o20_AntiTreasure, i);
            
            with (objectID)
            {
                if (xPos == arg1 && yPos == arg2)
                    objectCount += count;
            }
        }
    }
    
    if (arg0 == PIECE_SPRAY)
    {
        for (var i = 0; i < instance_number(o20_Spray); i += 1)
        {
            var objectID = instance_find(o20_Spray, i);
            
            with (objectID)
            {
                if (xPos == arg1 && yPos == arg2)
                    objectCount++;
            }
        }
    }
    
    return objectCount;
}
