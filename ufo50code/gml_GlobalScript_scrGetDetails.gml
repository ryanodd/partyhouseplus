function scrGetDetails(arg0)
{
    if (arg0 < 1 || arg0 > global.NUM_GAMES)
        return false;
    
    var _details = false;
    var n = 0;
    
    for (var i = 1; i <= global.NUM_GAME_DETAILS; i++)
    {
        _details[n] = scrStringManual("detail_" + string(i), arg0);
        n++;
        _details[n] = scrReadStringManual(0, "detailValue" + string(i) + string(arg0), "");
        
        if (_details[n] == "")
            _details[n - 1] = "";
        
        n++;
    }
    
    var _foundDetail = false;
    
    for (var i = 1; i < array_length(_details); i += 2)
    {
        if (_details[i] != "")
            _foundDetail = true;
    }
    
    if (_foundDetail)
    {
        return _details;
    }
    else
    {
        n = 0;
        
        for (var i = 1; i <= global.NUM_GAME_DETAILS; i++)
        {
            _details[n] = scrReadStringManual(0, "trackVarName" + string(i) + string(arg0), "");
            n++;
            _details[n] = scrReadStringManual(0, "trackVarValue" + string(i) + string(arg0), "");
            n++;
        }
    }
    
    _foundDetail = false;
    
    for (var i = 0; i < array_length(_details); i++)
    {
        if (_details[i] != "")
            _foundDetail = true;
    }
    
    if (_foundDetail)
        return _details;
    
    return false;
}
