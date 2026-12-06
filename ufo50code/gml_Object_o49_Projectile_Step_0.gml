if (!verify(o49_Game))
    exit;

if (x < o49_Game.LEFT_EDGE || x > o49_Game.RIGHT_EDGE || y < o49_Game.TOP_EDGE || y > o49_Game.BOTTOM_EDGE || instance_place(x, y, o49__Wall) || instance_place(x, y, o49_Bumper))
{
    var xPos = true_round((x - (TILE_DIM / 2)) / TILE_DIM);
    var yPos = true_round((y - (TILE_DIM / 2)) / TILE_DIM);
    
    if (xPos < 0)
        xPos = 0;
    
    if (yPos < 0)
        yPos = 0;
    
    if (xPos > (o49_Game.BOARD_WIDTH - 1))
        xPos = o49_Game.BOARD_WIDTH - 1;
    
    if (yPos > (o49_Game.BOARD_HEIGHT - 1))
        yPos = o49_Game.BOARD_HEIGHT - 1;
    
    while (o49_Game.board[xPos][yPos] == image_index)
    {
        if (direction == 0)
            xPos--;
        
        if (direction == 180)
            xPos++;
        
        if (direction == 90)
            yPos++;
        
        if (direction == 270)
            yPos--;
        
        if (xPos < 0)
        {
            xPos = 0;
            break;
        }
        
        if (yPos < 0)
        {
            yPos = 0;
            break;
        }
        
        if (xPos > (o49_Game.BOARD_WIDTH - 1))
        {
            xPos = o49_Game.BOARD_WIDTH - 1;
            break;
        }
        
        if (yPos > (o49_Game.BOARD_HEIGHT - 1))
        {
            yPos = o49_Game.BOARD_HEIGHT - 1;
            break;
        }
    }
    
    if (o49_Game.board[xPos][yPos] >= 0 && o49_Game.board[xPos][yPos] != image_index && o49_Game.board[xPos][yPos] != o49_Game.BUMPER)
    {
        o49_Game.board[xPos][yPos] = image_index;
        var powerUp = instance_position((xPos * TILE_DIM) + (TILE_DIM / 2), (yPos * TILE_DIM) + (TILE_DIM / 2), o49_PowerUps);
        
        with (o49_Racer)
        {
            if (myColor == other.image_index)
                scr49_ClaimPowerUp(powerUp);
        }
    }
    
    instance_destroy();
}
