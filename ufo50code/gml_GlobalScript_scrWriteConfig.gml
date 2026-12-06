function scrWriteConfig(arg0, arg1)
{
    var _key = string(arg0);
    var _value = real(arg1);
    
    if (!is_struct(global.configSaveData))
        return false;
    
    variable_struct_set(global.configSaveData, _key, _value);
    return true;
}
