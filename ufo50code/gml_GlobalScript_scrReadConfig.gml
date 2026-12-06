function scrReadConfig(arg0, arg1)
{
    var _key = string(arg0);
    var _defaultValue = real(arg1);
    
    if (!is_struct(global.configSaveData))
        return _defaultValue;
    
    var _value = variable_struct_get(global.configSaveData, _key);
    
    if (is_undefined(_value))
        return _defaultValue;
    
    _value = real(_value);
    return _value;
}
