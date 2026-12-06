function scrReadAccount(arg0, arg1)
{
    var _key = string(arg0);
    var _defaultValue = real(arg1);
    
    if (!is_struct(global.accountSaveData))
        return _defaultValue;
    
    var _value = variable_struct_get(global.accountSaveData, _key);
    
    if (is_undefined(_value))
        return _defaultValue;
    
    _value = real(_value);
    return _value;
}
