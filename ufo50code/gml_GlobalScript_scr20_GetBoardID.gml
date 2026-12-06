function scr20_GetBoardID(arg0, arg1, arg2)
{
    var returnID = -4;
    
    if (arg0 == PIECE_PLAYER)
    {
        with (o20_Game)
        {
            for (var p = 0; p < 2; p++)
            {
                if (arg1 == playerX[p] && arg2 == playerY[p])
                {
                    with (o20_Hunter)
                    {
                        if (controller == p)
                            returnID = id;
                    }
                }
            }
        }
    }
    
    if (arg0 == PIECE_OPPONENT)
    {
        with (o20_Game)
        {
            if (arg1 == playerX[!cp] && arg2 == playerY[!cp])
            {
                with (o20_Hunter)
                {
                    if (controller == !other.cp)
                        returnID = id;
                }
            }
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
                    returnID = objectID;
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
                    returnID = objectID;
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
                    returnID = objectID;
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
                    returnID = objectID;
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
                    returnID = objectID;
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
                    returnID = objectID;
            }
        }
    }
    
    return returnID;
}
