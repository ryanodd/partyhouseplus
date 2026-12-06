function scrReadSaveStatusManual(arg0)
{
    if (global.cheatedNoLoad || inRecordOrPlayback())
        return false;
    
    var _dataList = struct_get_names(global.currProfileSaveData);
    var _prefix = "game" + string(arg0) + "_";
    var _foundPrefix = false;
    
    for (var i = 0; i < array_length(_dataList); i++)
    {
        var _itemName = _dataList[i];
        
        if (string_pos(_prefix, _itemName) >= 1)
        {
            _foundPrefix = true;
            break;
        }
    }
    
    return _foundPrefix;
}
