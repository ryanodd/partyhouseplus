function scrTermOutputGen()
{
    TERM_LINES = 17;
    TERM_LINE_LENGTH = 12;
    TERM_PAGES = 16;
    termListPos = 1;
    scrTermOutputClear();
    
    with (oMemPage)
        instance_destroy();
    
    memoryOutput = array_create(0);
    
    for (var p = 0; p < TERM_PAGES; p++)
    {
        var _memPage = instance_create_depth(-32, -32, 0, oMemPage);
        
        with (_memPage)
        {
            content = false;
            
            for (var i = 0; i < other.TERM_LINE_LENGTH; i++)
            {
                for (var j = 0; j < other.TERM_LINES; j++)
                {
                    content[i][j] = irandom_range(0, 255);
                    overlay[i][j] = "";
                }
            }
            
            var _reps = irandom_range(8, 16);
            
            repeat (_reps)
            {
                var _len = irandom_range(1, 16);
                var _x = irandom_range(0, other.TERM_LINE_LENGTH - 1);
                var _y = irandom_range(0, other.TERM_LINES - 1);
                
                repeat (_len)
                {
                    if (_x < other.TERM_LINE_LENGTH && _y < other.TERM_LINES)
                        content[_x][_y] = 255;
                    
                    _x++;
                    
                    if (_x >= other.TERM_LINE_LENGTH)
                    {
                        _x = 0;
                        _y++;
                    }
                }
            }
        }
        
        memoryOutput[p] = _memPage;
    }
    
    if (!global.solutionState && !global.crashToTerminal)
    {
        var _firstPage = memoryOutput[0];
        
        with (_firstPage)
        {
            var _symX = irandom_range(1, other.TERM_LINE_LENGTH - 3);
            var _symY = irandom_range(2, other.TERM_LINES - 3);
            content[_symX][_symY] = 0;
            content[_symX + 1][_symY] = 1;
            content[_symX][_symY + 1] = 2;
            content[_symX + 1][_symY + 1] = 3;
            
            if (content[_symX - 1][_symY - 1] <= 3)
                content[_symX - 1][_symY - 1] = 4;
            
            if (content[_symX][_symY - 1] <= 3)
                content[_symX][_symY - 1] = 4;
            
            if (content[_symX + 1][_symY - 1] <= 3)
                content[_symX + 1][_symY - 1] = 4;
            
            if (content[_symX + 2][_symY - 1] <= 3)
                content[_symX + 2][_symY - 1] = 4;
            
            if (content[_symX - 1][_symY] <= 3)
                content[_symX - 1][_symY] = 4;
            
            if (content[_symX + 2][_symY] <= 3)
                content[_symX + 2][_symY] = 4;
            
            if (content[_symX - 1][_symY + 1] <= 3)
                content[_symX - 1][_symY + 1] = 4;
            
            if (content[_symX + 2][_symY + 1] <= 3)
                content[_symX + 2][_symY + 1] = 4;
            
            if (content[_symX - 1][_symY + 2] <= 3)
                content[_symX - 1][_symY + 2] = 4;
            
            if (content[_symX][_symY + 2] <= 3)
                content[_symX][_symY + 2] = 4;
            
            if (content[_symX + 1][_symY + 2] <= 3)
                content[_symX + 1][_symY + 2] = 4;
            
            if (content[_symX + 2][_symY + 2] <= 3)
                content[_symX + 2][_symY + 2] = 4;
        }
    }
    else
    {
        var _firstPage = memoryOutput[0];
        
        with (_firstPage)
        {
            isTerminalCode = false;
            var _hint = scrGetHint();
            _hint = string_line_breaks(_hint, other.TERM_LINE_LENGTH, 0);
            var _hintY;
            
            if (!isTerminalCode)
            {
                _hintY = irandom_range(2, other.TERM_LINES - 1 - array_length(_hint));
                
                for (var i = -1; i <= array_length(_hint); i++)
                {
                    for (var j = 0; j < other.TERM_LINE_LENGTH; j++)
                        overlay[j][_hintY + i] = ".";
                }
            }
            else
            {
                _hintY = irandom_range(5, other.TERM_LINES - 4 - array_length(_hint));
                
                for (var i = -4; i <= (array_length(_hint) + 3); i++)
                {
                    for (var j = 0; j < other.TERM_LINE_LENGTH; j++)
                        overlay[j][_hintY + i] = ".";
                }
            }
            
            for (var i = 0; i < array_length(_hint); i++)
            {
                for (var j = 0; j < string_length(_hint[i]); j++)
                {
                    var _char = string_char_at(_hint[i], j + 1);
                    overlay[j][_hintY + i] = _char;
                }
            }
        }
    }
    
    global.memoryMessagePage = irandom_range(1, TERM_PAGES - 1);
    var _randPage = memoryOutput[global.memoryMessagePage];
    
    with (_randPage)
    {
        var _msg = global.memoryMessage;
        _msg = "................" + _msg + "................";
        var _msgX = irandom_range(0, other.TERM_LINE_LENGTH - 6);
        var _msgY = irandom_range(2, other.TERM_LINES - 4);
        
        for (var i = 1; i <= string_length(_msg); i++)
        {
            var _char = string_char_at(_msg, i);
            overlay[_msgX][_msgY] = _char;
            _msgX += 1;
            
            if (_msgX >= other.TERM_LINE_LENGTH)
            {
                _msgX = 0;
                _msgY++;
                
                if (_msgY >= other.TERM_LINES)
                    _msgY = 1;
            }
        }
    }
    
    pageNum = 0;
    pageNumTarget = 0;
    return true;
}
