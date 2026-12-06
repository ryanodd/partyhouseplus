function scrReadSavedItemStatusManual(arg0, arg1)
{
    var _key = "game" + string(arg0) + "_" + string(arg1);
    
    if (global.cheatedNoLoad || inRecordOrPlayback())
        return false;
    
    var _value = variable_struct_get(global.currProfileSaveData, _key);
    
    if (is_undefined(_value))
        return false;
    else
        return true;
}
