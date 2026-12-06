function scrCloseCurrFile()
{
    if (global.currProfileSaveNum == 0)
        return false;
    
    if (!is_struct(global.currProfileSaveData))
        return false;
    
    if (global.needToSaveProfile == true)
    {
        var _filename = string_replace(global.SAVE_FILE, "*", string(global.currProfileSaveNum));
        var _filestring = json_stringify(global.currProfileSaveData);
        _filestring = base64_encode(_filestring);
        var _buffer = buffer_create(string_byte_length(_filestring) + 1, buffer_fixed, 1);
        buffer_write(_buffer, buffer_string, _filestring);
        buffer_save(_buffer, _filename);
        buffer_delete(_buffer);
        global.needToSaveProfile = false;
    }
    
    global.currProfileSaveNum = 0;
    global.currProfileSaveData = undefined;
    global.currProfileSaveData = {};
    return true;
}
