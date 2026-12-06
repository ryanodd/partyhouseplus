function scr49_MoveDecision(arg0, arg1)
{
    var xGrid = floor(arg0 / TILE_DIM);
    var yGrid = floor(arg1 / TILE_DIM);
    
    if (xGrid < 0 || xGrid >= o49_Game.BOARD_WIDTH || yGrid < 0 || yGrid >= o49_Game.BOARD_HEIGHT)
        return false;
    
    adjacent[LEFT] = -5;
    adjacent[RIGHT] = -5;
    adjacent[UP] = -5;
    adjacent[DOWN] = -5;
    
    if (xGrid > 0)
    {
        var square = o49_Game.board[xGrid - 1][yGrid];
        
        if (square >= 0)
        {
            if (square != myColor && intel >= 1)
                adjacent[LEFT] = 2;
            else
                adjacent[LEFT] = 1;
        }
    }
    
    if (xGrid < (o49_Game.BOARD_WIDTH - 1))
    {
        var square = o49_Game.board[xGrid + 1][yGrid];
        
        if (square >= 0)
        {
            if (square != myColor && intel >= 1)
                adjacent[RIGHT] = 2;
            else
                adjacent[RIGHT] = 1;
        }
    }
    
    if (yGrid > 0)
    {
        var square = o49_Game.board[xGrid][yGrid - 1];
        
        if (square >= 0)
        {
            if (square != myColor && intel >= 1)
                adjacent[UP] = 2;
            else
                adjacent[UP] = 1;
        }
    }
    
    if (yGrid < (o49_Game.BOARD_HEIGHT - 1))
    {
        var square = o49_Game.board[xGrid][yGrid + 1];
        
        if (square >= 0)
        {
            if (square != myColor && intel >= 1)
                adjacent[DOWN] = 2;
            else
                adjacent[DOWN] = 1;
        }
    }
    
    if (willFollow && verify(o49_Racer))
    {
        adjacent[LEFT] = -5;
        adjacent[RIGHT] = -5;
        adjacent[UP] = -5;
        adjacent[DOWN] = -5;
        
        if (xGrid > 0)
        {
            var square = o49_Game.board[xGrid - 1][yGrid];
            
            if (square >= 0)
            {
                adjacent[DOWN] = 1;
                
                if (x > o49_Racer.x && faceDirection != RIGHT)
                    adjacent[LEFT] = 2;
            }
        }
        
        if (xGrid < (o49_Game.BOARD_WIDTH - 1))
        {
            var square = o49_Game.board[xGrid + 1][yGrid];
            
            if (square >= 0)
            {
                adjacent[DOWN] = 1;
                
                if (x < o49_Racer.x && faceDirection != LEFT)
                    adjacent[RIGHT] = 2;
            }
        }
        
        if (yGrid > 0)
        {
            var square = o49_Game.board[xGrid][yGrid - 1];
            
            if (square >= 0)
            {
                adjacent[DOWN] = 1;
                
                if (y > o49_Racer.y && faceDirection != DOWN)
                    adjacent[UP] = 2;
            }
        }
        
        if (yGrid < (o49_Game.BOARD_HEIGHT - 1))
        {
            var square = o49_Game.board[xGrid][yGrid + 1];
            
            if (square >= 0)
            {
                adjacent[DOWN] = 1;
                
                if (y < o49_Racer.y && faceDirection != UP)
                    adjacent[DOWN] = 2;
            }
        }
        
        if (instance_position(arg0 - TILE_DIM, arg1, o49__Wall))
            adjacent[LEFT] = -7;
        
        if (instance_position(arg0 + TILE_DIM, arg1, o49__Wall))
            adjacent[RIGHT] = -7;
        
        if (instance_position(arg0, arg1 - TILE_DIM, o49__Wall))
            adjacent[UP] = -7;
        
        if (instance_position(arg0, arg1 + TILE_DIM, o49__Wall))
            adjacent[DOWN] = -7;
    }
    
    if (faceDirection == UP)
        adjacent[DOWN]--;
    
    if (faceDirection == DOWN)
        adjacent[UP]--;
    
    if (faceDirection == LEFT)
        adjacent[RIGHT]--;
    
    if (faceDirection == RIGHT)
        adjacent[LEFT]--;
    
    if (xGrid == 0)
        adjacent[LEFT] = -7;
    
    if (xGrid == (o49_Game.BOARD_WIDTH - 1))
        adjacent[RIGHT] = -7;
    
    if (yGrid == 0)
        adjacent[UP] = -7;
    
    if (yGrid == (o49_Game.BOARD_HEIGHT - 1))
        adjacent[DOWN] = -7;
    
    if (instance_position(arg0 - TILE_DIM, arg1, o49_TimerWallDown))
        adjacent[LEFT] = -7;
    
    if (instance_position(arg0 + TILE_DIM, arg1, o49_TimerWallDown))
        adjacent[RIGHT] = -7;
    
    if (instance_position(arg0, arg1 - TILE_DIM, o49_TimerWallDown))
        adjacent[UP] = -7;
    
    if (instance_position(arg0, arg1 + TILE_DIM, o49_TimerWallDown))
        adjacent[DOWN] = -7;
    
    if (instance_position(arg0 - TILE_DIM, arg1, o49_SpikeBall))
        adjacent[LEFT] = -7;
    
    if (instance_position(arg0 + TILE_DIM, arg1, o49_SpikeBall))
        adjacent[RIGHT] = -7;
    
    if (instance_position(arg0, arg1 - TILE_DIM, o49_SpikeBall))
        adjacent[UP] = -7;
    
    if (instance_position(arg0, arg1 + TILE_DIM, o49_SpikeBall))
        adjacent[DOWN] = -7;
    
    var priority = -10;
    var i = defaultDirection;
    var bestDirection = i;
    
    repeat (4)
    {
        if (adjacent[i] > priority)
        {
            priority = adjacent[i];
            bestDirection = i;
        }
        
        i += defaultRotation;
        
        if (i > 4)
            i = 1;
        
        if (i < 1)
            i = 4;
    }
    
    return bestDirection;
}
