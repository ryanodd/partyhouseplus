function scrReadStringManual(arg0, arg1, arg2)
{
    var _key = "game" + string(arg0) + "_" + string(arg1);
    var _defaultValue = arg2;
    
    if (global.cheatedNoLoad || inRecordOrPlayback())
        return _defaultValue;
    
    if (!is_struct(global.currProfileSaveData))
        return _defaultValue;
    
    var _value = variable_struct_get(global.currProfileSaveData, _key);
    
    if (is_undefined(_value))
        return _defaultValue;
    
    _value = string(_value);
    return _value;
}
