function scrCloseConfig()
{
    if (!is_struct(global.configSaveData))
        return false;
    
    var _filestring = json_stringify(global.configSaveData, true);
    var _buffer = buffer_create(string_byte_length(_filestring) + 1, buffer_fixed, 1);
    buffer_write(_buffer, buffer_string, _filestring);
    buffer_save(_buffer, global.CONFIG_FILE);
    buffer_delete(_buffer);
    global.configSaveData = undefined;
    global.configSaveData = {};
    return true;
}
