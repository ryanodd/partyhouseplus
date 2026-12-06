function scrReadJSON(arg0)
{
    var _langHeader = global.LANG_HEADERS[global.language];
    var _filename = string_replace(global.EXTERNAL_TEXT_FILE, "*", arg0);
    _filename = string_replace(_filename, "#", _langHeader);
    var _struct = {};
    var _array = array_create(0);
    
    if (!file_exists(_filename))
        return _struct;
    
    var _file = file_text_open_read(_filename);
    var _lineNum = 0;
    
    while (!file_text_eof(_file))
    {
        var _line = file_text_readln(_file);
        _line = string_trim(_line);
        
        if (string_count(":", _line) == 0)
            continue;
        
        var _num = 0;
        var _split = array_create(0);
        _split[_num] = "";
        var _inQuotes = false;
        
        for (var i = 1; i <= string_length(_line); i++)
        {
            var _char = string_char_at(_line, i);
            
            if (_char == "\"" && !_inQuotes)
            {
                _inQuotes = true;
            }
            else if (_char == "\"" && _inQuotes)
            {
                _inQuotes = false;
            }
            else if (_char == "," && !_inQuotes)
            {
                _num++;
                _split[_num] = "";
            }
            else if (_char == ":" && !_inQuotes)
            {
                _num++;
                _split[_num] = "";
            }
            else
            {
                _split[_num] += _char;
            }
        }
        
        var _name = string_trim(_split[0]);
        var _value = string_trim(_split[1]);
        _array[_lineNum][0] = _name;
        _array[_lineNum][1] = _value;
        variable_struct_set(_struct, _name, _value);
        _lineNum++;
    }
    
    file_text_close(_file);
    _struct.ordered_array = _array;
    return _struct;
}
