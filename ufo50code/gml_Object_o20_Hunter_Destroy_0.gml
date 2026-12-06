with (o20_Game)
{
    if (numPlayers == 2)
    {
        if (treasure[other.controller] == 1)
        {
            treasure[other.controller]--;
            var newTreasure = instance_create(LEFT_X + (DELTA_X * playerX[other.controller]), TOP_Y + (DELTA_Y * playerY[other.controller]), o20_Treasure);
            
            if (verify(newTreasure))
            {
                newTreasure.xPos = playerX[other.controller];
                newTreasure.yPos = playerY[other.controller];
                newTreasure.image_speed = 0;
            }
        }
        else if (treasure[other.controller] >= 2)
        {
            treasure[other.controller] -= 2;
            var newTreasure = instance_create(LEFT_X + (DELTA_X * playerX[other.controller]), TOP_Y + (DELTA_Y * playerY[other.controller]), o20_Treasure);
            
            if (verify(newTreasure))
            {
                newTreasure.xPos = playerX[other.controller];
                newTreasure.yPos = playerY[other.controller];
                newTreasure.image_speed = 0;
                newTreasure.count = 2;
            }
        }
    }
    
    playerX[other.controller] = -10;
    playerY[other.controller] = -10;
}
