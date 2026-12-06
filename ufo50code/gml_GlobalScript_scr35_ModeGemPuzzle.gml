function scr35_ModeGemPuzzle()
{
    if (instance_exists(oTextBox))
        exit;
    
    scrGetInput(0);
    
    if (puzzleCurrent == -4)
    {
        gameState = UnknownEnum.Value_0;
        exit;
    }
    
    with (puzzleCurrent)
    {
        if (puzzleSolved > 0 || puzzleType != 0)
            exit;
        
        var _w = ds_grid_width(puzzleGrid);
        var _h = ds_grid_height(puzzleGrid);
        var _xPrev = selectX;
        var _yPrev = selectY;
        
        if (other.pressUp)
        {
            selectYp = selectY;
            
            if (selectY == 0)
                selectY = _h - 1;
            else
                selectY = max(selectY - 1, 0);
        }
        else if (other.pressDown)
        {
            selectYp = selectY;
            
            if (selectY == (_h - 1))
                selectY = 0;
            else
                selectY = min(selectY + 1, _h - 1);
        }
        else if (other.pressLeft)
        {
            selectXp = selectX;
            
            if (selectX == 0)
                selectX = _w - 1;
            else
                selectX = max(selectX - 1, 0);
        }
        else if (other.pressRight)
        {
            selectXp = selectX;
            
            if (selectX == (_w - 1))
                selectX = 0;
            else
                selectX = min(selectX + 1, _w - 1);
        }
        
        if (selectY != _yPrev || selectX != _xPrev)
        {
            with (o35_Game)
                scrSfx(soundGemPuzzleNavi, 50);
        }
        
        if (other.fire2pressed)
        {
            with (o35_Game)
                scrSfx(soundGemPuzzleToggle, 50);
            
            var _hold = ds_grid_get(puzzleGrid, selectX, selectY);
            ds_grid_set(puzzleGrid, selectX, selectY, ds_grid_get(puzzleGrid, selectXp, selectYp));
            ds_grid_set(puzzleGrid, selectXp, selectYp, _hold);
        }
    }
    
    if (fire1pressed)
    {
        puzzleCurrent = -4;
        gameState = UnknownEnum.Value_0;
    }
}

enum UnknownEnum
{
    Value_0
}
