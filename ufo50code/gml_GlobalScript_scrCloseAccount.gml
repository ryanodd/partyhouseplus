function scrCloseAccount()
{
    if (!is_struct(global.accountSaveData))
        return false;
    
    if (global.needToSaveAccount == true)
    {
        var _filestring = json_stringify(global.accountSaveData, true);
        _filestring = base64_encode(_filestring);
        var _buffer = buffer_create(string_byte_length(_filestring) + 1, buffer_fixed, 1);
        buffer_write(_buffer, buffer_string, _filestring);
        buffer_save(_buffer, global.ACCOUNT_FILE);
        buffer_delete(_buffer);
        global.needToSaveAccount = false;
    }
    
    global.accountSaveData = undefined;
    global.accountSaveData = {};
    return true;
}
