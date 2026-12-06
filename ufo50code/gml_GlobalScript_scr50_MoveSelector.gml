function scr50_MoveSelector()
{
    var originalX = selX;
    var originalY = selY;
    
    if (pressLeft)
    {
        var distanceToEdge = selX;
        
        repeat (distanceToEdge)
        {
            selX--;
            
            if (selX < 0)
                selX = 0;
            
            if (selectable[selX][selY])
                break;
        }
        
        if (selX == originalX || !selectable[selX][selY])
        {
            selX = originalX;
            
            repeat (5)
            {
                selX--;
                
                if (selX < 0)
                    selX = GRID_X_NUM - 1;
                
                if (selectable[selX][selY])
                    break;
                
                repeat (5)
                {
                    selY--;
                    
                    if (selY < 0)
                        selY = GRID_Y_NUM - 1;
                    
                    if (selectable[selX][selY])
                        break;
                }
                
                if (selectable[selX][selY])
                    break;
            }
        }
    }
    else if (pressRight)
    {
        var distanceToEdge = GRID_X_NUM - 1 - originalX;
        
        repeat (distanceToEdge)
        {
            selX++;
            
            if (selX > (GRID_X_NUM - 1))
                selX = GRID_X_NUM - 1;
            
            if (selectable[selX][selY])
                break;
        }
        
        if (selX == originalX || !selectable[selX][selY])
        {
            selX = originalX;
            
            repeat (5)
            {
                selX++;
                
                if (selX > (GRID_X_NUM - 1))
                    selX = 0;
                
                if (selectable[selX][selY])
                    break;
                
                repeat (5)
                {
                    selY--;
                    
                    if (selY < 0)
                        selY = GRID_Y_NUM - 1;
                    
                    if (selectable[selX][selY])
                        break;
                }
                
                if (selectable[selX][selY])
                    break;
            }
        }
    }
    else if (pressUp)
    {
        var distanceToEdge = selY;
        
        repeat (distanceToEdge)
        {
            selY--;
            
            if (selectable[selX][selY])
                break;
        }
        
        if (selY == originalY || !selectable[selX][selY])
        {
            selY = originalY;
            
            repeat (5)
            {
                selY--;
                
                if (selY < 0)
                    selY = GRID_Y_NUM - 1;
                
                if (selectable[selX][selY])
                    break;
                
                repeat (5)
                {
                    selX++;
                    
                    if (selX > (GRID_X_NUM - 1))
                        selX = 0;
                    
                    if (selectable[selX][selY])
                        break;
                }
                
                if (selectable[selX][selY])
                    break;
            }
        }
    }
    else if (pressDown)
    {
        var distanceToEdge = GRID_Y_NUM - 1 - originalY;
        
        repeat (distanceToEdge)
        {
            selY++;
            
            if (selectable[selX][selY])
                break;
        }
        
        if (selY == originalY || !selectable[selX][selY])
        {
            selY = originalY;
            
            repeat (5)
            {
                selY++;
                
                if (selY > (GRID_Y_NUM - 1))
                    selY = 0;
                
                if (selectable[selX][selY])
                    break;
                
                repeat (5)
                {
                    selX++;
                    
                    if (selX > (GRID_X_NUM - 1))
                        selX = 0;
                    
                    if (selectable[selX][selY])
                        break;
                }
                
                if (selectable[selX][selY])
                    break;
            }
        }
    }
    
    if (pressUp || pressRight || pressDown || pressLeft)
    {
        if (selectMode == 3)
            scr50_Sfx(soundMapNaviB, 20);
        else
            scr50_Sfx(soundMapNaviA, 20);
        
        scr50_HoldFlicker();
    }
}
