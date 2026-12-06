function scrOpenFileManual(arg0)
{
    var _filename = string_replace(global.SAVE_FILE, "*", string(arg0));
    
    if (arg0 < 1 || arg0 > global.NUM_PROFILES)
    {
        global.currProfileSaveData = undefined;
        global.currProfileSaveData = {};
        return false;
    }
    
    global.currProfileSaveNum = arg0;
    
    if (!file_exists(_filename))
        return true;
    
    var _buffer = buffer_load(_filename);
    var _filestring = buffer_read(_buffer, buffer_string);
    _filestring = base64_decode(_filestring);
    var _error = false;
    
    try
    {
        global.currProfileSaveData = json_parse(_filestring);
    }
    catch (_exception)
    {
        _error = true;
    }
    
    buffer_delete(_buffer);
    
    if (_error)
        return false;
    else
        return true;
}
