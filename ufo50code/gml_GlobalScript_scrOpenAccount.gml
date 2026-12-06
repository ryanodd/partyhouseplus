function scrOpenAccount()
{
    var _error = false;
    
    if (!file_exists(global.ACCOUNT_FILE))
        return true;
    
    var _buffer = buffer_load(global.ACCOUNT_FILE);
    
    if (_buffer == -1)
        _error = true;
    
    try
    {
        _filestring = buffer_read(_buffer, buffer_string);
    }
    catch (_exception)
    {
        _filestring = "";
        _error = true;
    }
    
    var _filestring = base64_decode(_filestring);
    
    try
    {
        global.accountSaveData = json_parse(_filestring);
    }
    catch (_exception)
    {
        _error = true;
    }
    
    buffer_delete(_buffer);
    
    if (_error)
        file_delete(global.ACCOUNT_FILE);
    
    return true;
}
