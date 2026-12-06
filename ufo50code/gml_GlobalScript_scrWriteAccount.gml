function scrWriteAccount(arg0, arg1)
{
    var _key = string(arg0);
    var _value = real(arg1);
    
    if (!is_struct(global.accountSaveData))
        return false;
    
    global.needToSaveAccount = true;
    variable_struct_set(global.accountSaveData, _key, _value);
    return true;
}
