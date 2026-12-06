function scr50_FindSelectableLocation()
{
    var loopEscape = 0;
    
    while (!selectable[selX][selY])
    {
        loopEscape++;
        selX++;
        
        if (selX >= GRID_X_NUM)
        {
            selX = 0;
            selY--;
            
            if (selY < 0)
                selY = GRID_Y_NUM - 1;
        }
        
        if (loopEscape >= ((GRID_X_NUM * GRID_Y_NUM) + 1))
            break;
    }
}
