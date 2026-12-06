function scr48_MirrorMapVertical(arg0)
{
    for (var i = 0; i < (ATOM_WIDTH_TILE * ATOM_HEIGHT_TILE); i++)
    {
        var char = string_char_at(arg0, i + 1);
        var col = i - (floor(i / ATOM_WIDTH_TILE) * ATOM_WIDTH_TILE);
        var row = floor(i / ATOM_WIDTH_TILE);
        matrix[col][row] = char;
    }
    
    arg0 = "";
    var j = ATOM_HEIGHT_TILE - 1;
    
    while (j >= 0)
    {
        for (var i = 0; i < ATOM_WIDTH_TILE; i++)
            arg0 += matrix[i][j];
        
        j--;
    }
    
    return arg0;
}
