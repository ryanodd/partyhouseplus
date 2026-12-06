function scrCSVtoJSON(arg0, arg1, arg2)
{
    var _gameID;
    
    if (arg1 == "m")
        _gameID = 51;
    else
        _gameID = real(arg1);
    
    var _array = array_create(0);
    var _filename = "csv\\" + arg0;
    var _file = file_text_open_read(_filename);
    
    if (!file_exists(_filename))
        return false;
    
    file_text_readln(_file);
    trace(arg2);
    trace(arg0);
    var _lineNum = 0;
    
    while (!file_text_eof(_file))
    {
        var _line = file_text_readln(_file);
        _line = string_trim(_line);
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
            else
            {
                _split[_num] += _char;
            }
        }
        
        var _name = _split[0];
        var _columnNum = global.LANG_COLUMN_NUM[arg2];
        var _value;
        
        if (_columnNum < array_length(_split))
            _value = _split[_columnNum];
        else
            _value = global.EXTERNAL_TEXT_ERROR;
        
        if (array_length(_split) < 2)
            trace("Error with " + string(_split[0]));
        
        var _lim = _split[2];
        
        if (array_length(_split) < 3)
            trace("Error with " + string(_split[0]));
        
        var _wl = _split[3];
        
        if (array_length(_split) < 4)
            trace("Error with " + string(_split[0]));
        
        var _wc = _split[4];
        _array[_lineNum][0] = _name;
        _array[_lineNum][1] = _value;
        _lineNum++;
        
        if (_lim != "0")
        {
            _array[_lineNum][0] = _name + "_lim";
            _array[_lineNum][1] = _lim;
            _lineNum++;
        }
        
        if (_wl != "0")
        {
            _array[_lineNum][0] = _name + "_wl";
            _array[_lineNum][1] = _wl;
            _lineNum++;
        }
        
        if (_wc != "0")
        {
            _array[_lineNum][0] = _name + "_wc";
            _array[_lineNum][1] = _wc;
            _lineNum++;
        }
    }
    
    file_text_close(_file);
    var _json_filename;
    
    if (global.encoding[_gameID] != 2)
    {
        _json_filename = "json\\" + global.LANG_HEADERS[arg2] + "\\" + arg1 + "_Text.json";
        _file = file_text_open_write(_json_filename);
        file_text_write_string(_file, "{");
        file_text_writeln(_file);
        
        for (var i = 0; i < array_length(_array); i++)
        {
            var _name = _array[i][0];
            var _value = _array[i][1];
            
            if (_name == "" || _name == "_lim" || _name == "_wl" || _name == "_wc")
            {
                file_text_writeln(_file);
                file_text_writeln(_file);
                file_text_writeln(_file);
            }
            else
            {
                file_text_write_string(_file, "\"" + _name + "\":");
                var _spacer = "";
                
                while (string_length(_name + _spacer) < 30)
                    _spacer += " ";
                
                file_text_write_string(_file, _spacer + "\t");
                file_text_write_string(_file, "\"" + _value + "\",");
                file_text_writeln(_file);
            }
        }
        
        file_text_write_string(_file, "}");
        file_text_writeln(_file);
        file_text_close(_file);
    }
    else
    {
        var _code_filename = "code\\script.txt";
        _file = file_text_open_append(_code_filename);
        file_text_write_string(_file, "\tif (global.language == global." + global.LANG_CONSTANT_NAME[arg2] + ")");
        file_text_writeln(_file);
        file_text_write_string(_file, "\t{");
        file_text_writeln(_file);
        
        for (var i = 0; i < array_length(_array); i++)
        {
            var _name = _array[i][0];
            var _value = _array[i][1];
            
            if (_name != "" && _name != "_lim" && _name != "_wc" && _name != "_wl")
            {
                file_text_write_string(_file, "\t\tglobal.TEXT_META[$ \"" + _name + "\"] = \"" + _value + "\";");
                file_text_writeln(_file);
            }
        }
        
        file_text_write_string(_file, "\t}");
        file_text_writeln(_file);
        file_text_close(_file);
    }
    
    if (global.encoding[_gameID] == 1)
    {
        _file = file_text_open_read(_json_filename);
        var _filestring = "";
        
        while (!file_text_eof(_file))
            _filestring += file_text_readln(_file);
        
        file_text_close(_file);
        _filestring = base64_encode(_filestring);
        _file = file_text_open_write(_json_filename);
        file_text_write_string(_file, _filestring);
        file_text_close(_file);
    }
}
