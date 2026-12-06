function scr48_MirrorMapHorizontal(arg0)
{
    for (var i = 0; i < (ATOM_WIDTH_TILE * ATOM_HEIGHT_TILE); i++)
    {
        var char = string_char_at(arg0, i + 1);
        var col = i - (floor(i / ATOM_WIDTH_TILE) * ATOM_WIDTH_TILE);
        var row = floor(i / ATOM_WIDTH_TILE);
        matrix[col][row] = char;
    }
    
    arg0 = "";
    
    for (var j = 0; j < ATOM_HEIGHT_TILE; j++)
    {
        var i = ATOM_WIDTH_TILE - 1;
        
        while (i >= 0)
        {
            arg0 += matrix[i][j];
            i--;
        }
    }
    
    return arg0;
}
