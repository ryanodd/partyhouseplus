function scrGetRecords()
{
    var _records = array_create(0);
    
    for (var i = 1; i <= global.NUM_GAMES; i++)
    {
        var _played;
        
        if (scrReadReal("gameRunCount" + string(global.mGameID[i]), 0) > 0)
            _played = true;
        else
            _played = false;
        
        if (global.arcadeCabinetMode)
            _played = true;
        
        var _winStatus = scrReadReal("gameWin" + string(global.mGameID[i]), 0);
        _records[i] = "";
        
        if (_played)
        {
            if (_winStatus >= global.GOLD_WIN)
                _records[i] = scrGetRecord(global.mGameID[i], true);
            else
                _records[i] = scrGetRecord(global.mGameID[i], false);
        }
        
        if (_records[i] == "")
            _records[i] = scrString("bar_no_record");
        
        _records[i] = string_copy(_records[i], 1, 16);
    }
    
    return _records;
}
