function scrSaveReset(arg0, arg1 = "")
{
    if (global.currFile < 1 || global.currFile > global.NUM_PROFILES)
        return false;
    
    if (arg0 < 1 || arg0 > global.NUM_GAMES)
        return false;
    
    if (global.cheatedNoSave || inRecordOrPlayback())
        return false;
    
    global.needToSaveProfile = true;
    scrOpenCurrFile();
    var _dataList = struct_get_names(global.currProfileSaveData);
    var _prefix = "game" + string(arg0) + "_";
    _prefix += arg1;
    
    for (var i = 0; i < array_length(_dataList); i++)
    {
        var _itemName = _dataList[i];
        
        if (string_pos(_prefix, _itemName) >= 1)
            struct_remove(global.currProfileSaveData, _itemName);
    }
    
    if (arg0 == 37)
    {
        global.timeStampIncremental = scrCurrentTime();
        global.timeSumIncremental = 0;
    }
    
    scrCloseCurrFile();
}
