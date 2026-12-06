function scrLoadLibraryText()
{
    global.TEXT_LIBRARY = undefined;
    global.TEXT_LIBRARY = {};
    global.TEXT_META = undefined;
    global.TEXT_META = {};
    var _langHeader = global.LANG_HEADERS[global.language];
    var libFile = string_replace(global.EXTERNAL_TEXT_FILE, "*", "0");
    libFile = string_replace(libFile, "#", _langHeader);
    
    if (!file_exists(libFile))
        return false;
    
    var libBuffer = buffer_load(libFile);
    var libContent = buffer_read(libBuffer, buffer_string);
    
    if (global.decoding[0] == 1)
        libContent = base64_decode(libContent);
    
    buffer_delete(libBuffer);
    global.TEXT_LIBRARY = json_parse(libContent);
    
    if (is_undefined(global.TEXT_LIBRARY))
        return false;
    
    if (global.decoding[51] != 2)
    {
        var metaFile = string_replace(global.EXTERNAL_TEXT_FILE, "*", "m");
        metaFile = string_replace(metaFile, "#", _langHeader);
        
        if (!file_exists(metaFile))
            return false;
        
        var metaBuffer = buffer_load(metaFile);
        var metaContent = buffer_read(metaBuffer, buffer_string);
        buffer_delete(metaBuffer);
        global.TEXT_META = json_parse(metaContent);
        
        if (is_undefined(global.TEXT_META))
            return false;
    }
    else
    {
        scrLoadInternalText();
    }
    
    return true;
}
