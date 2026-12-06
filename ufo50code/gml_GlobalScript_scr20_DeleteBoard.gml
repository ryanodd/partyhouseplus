function scr20_DeleteBoard(arg0, arg1, arg2)
{
    var deletedObject = false;
    
    if (arg0 == PIECE_ENEMY)
    {
        for (var i = 0; i < instance_number(o20_Enemy); i += 1)
        {
            var objectID = instance_find(o20_Enemy, i);
            
            with (objectID)
            {
                if (xPos == arg1 && yPos == arg2)
                {
                    deletedObject = true;
                    instance_destroy();
                }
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
                {
                    deletedObject = true;
                    var wallDown = instance_create(x, y, oEffect);
                    
                    with (wallDown)
                    {
                        sprite_index = s20_WallDown;
                        image_speed = 0.3;
                        depth = other.depth;
                    }
                    
                    instance_destroy();
                }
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
                {
                    deletedObject = true;
                    instance_destroy();
                }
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
                {
                    deletedObject = true;
                    instance_destroy();
                }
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
                {
                    deletedObject = true;
                    instance_destroy();
                }
            }
        }
    }
    
    return deletedObject;
}
