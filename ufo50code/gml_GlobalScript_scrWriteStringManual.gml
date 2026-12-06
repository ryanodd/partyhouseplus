function scrWriteStringManual(arg0, arg1, arg2)
{
    if (global.cheatedNoSave || inRecordOrPlayback())
        return false;
    
    var _key = "game" + string(arg0) + "_" + string(arg1);
    var _value = arg2;
    
    if (!is_struct(global.currProfileSaveData))
        return false;
    
    global.needToSaveProfile = true;
    _value = string(_value);
    variable_struct_set(global.currProfileSaveData, _key, _value);
    return true;
}
