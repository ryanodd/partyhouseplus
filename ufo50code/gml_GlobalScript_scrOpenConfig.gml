function scrOpenConfig()
{
    var _error = false;
    
    if (!file_exists(global.CONFIG_FILE))
        return true;
    
    var _buffer = buffer_load(global.CONFIG_FILE);
    
    if (_buffer == -1)
        _error = true;
    
    var _filestring;
    
    try
    {
        _filestring = buffer_read(_buffer, buffer_string);
    }
    catch (_exception)
    {
        _filestring = "";
        _error = true;
    }
    
    try
    {
        global.configSaveData = json_parse(_filestring);
    }
    catch (_exception)
    {
        _error = true;
    }
    
    buffer_delete(_buffer);
    
    if (_error)
    {
        file_delete(global.CONFIG_FILE);
        
        if (file_exists(global.CONFIG_BACKUP))
        {
            file_copy(global.CONFIG_BACKUP, global.CONFIG_FILE);
            file_delete(global.CONFIG_BACKUP);
            var _errorAgain = false;
            _buffer = buffer_load(global.CONFIG_FILE);
            
            if (_buffer == -1)
                _errorAgain = true;
            
            try
            {
                _filestring = buffer_read(_buffer, buffer_string);
            }
            catch (_exception)
            {
                _filestring = "";
                _errorAgain = true;
            }
            
            try
            {
                global.configSaveData = json_parse(_filestring);
            }
            catch (_exception)
            {
                _errorAgain = true;
            }
            
            buffer_delete(_buffer);
            
            if (_errorAgain)
                file_delete(global.CONFIG_FILE);
        }
        
        return false;
    }
    else
    {
        return true;
    }
}
