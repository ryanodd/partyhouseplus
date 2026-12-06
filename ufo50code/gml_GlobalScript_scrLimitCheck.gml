function scrLimitCheck()
{
    var _file = file_text_open_write(global.LANG_HEADERS[global.language] + "-errors.txt");
    
    for (var _game = 0; _game <= 51; _game++)
    {
        var _keys, _struct;
        
        if (_game >= 1 && _game <= 50)
        {
            var _gameID = global.mGameID[_game];
            _struct = global.TEXT_GAME[_gameID];
            _keys = variable_struct_get_names(_struct);
            file_text_write_string(_file, "");
            file_text_writeln(_file);
            file_text_write_string(_file, "***" + global.mGameTitle[_game] + "***");
            file_text_writeln(_file);
        }
        else if (_game == 0)
        {
            _struct = global.TEXT_LIBRARY;
            _keys = variable_struct_get_names(_struct);
            file_text_write_string(_file, "");
            file_text_writeln(_file);
            file_text_write_string(_file, "***LIBRARY***");
            file_text_writeln(_file);
        }
        else if (_game == 51)
        {
            _struct = global.TEXT_META;
            _keys = variable_struct_get_names(_struct);
            file_text_write_string(_file, "");
            file_text_writeln(_file);
            file_text_write_string(_file, "***META***");
            file_text_writeln(_file);
        }
        
        var i = array_length(_keys) - 1;
        
        while (i >= 0)
        {
            var _key = _keys[i];
            var _value = variable_struct_get(_struct, _key);
            
            if (string_ends_with(_key, "_lim") || string_ends_with(_key, "_wl") || string_ends_with(_key, "_wc"))
            {
            }
            else
            {
                var _lim = variable_struct_get(_struct, _key + "_lim");
                
                if (is_undefined(_lim))
                {
                    _lim = "0";
                    _wl = variable_struct_get(_struct, _key + "_wl");
                    
                    if (is_undefined(_wl))
                        _wl = struct_get_from_hash(_struct, variable_get_hash("default_wl"));
                    
                    if (is_undefined(_wl))
                        _wl = "0";
                    
                    _wc = variable_struct_get(_struct, _key + "_wc");
                    
                    if (is_undefined(_wc))
                        _wc = struct_get_from_hash(_struct, variable_get_hash("default_wc"));
                    
                    if (is_undefined(_wc))
                        _wc = "0";
                }
                else
                {
                    _wl = "0";
                    _wc = "0";
                }
                
                _lim = real(_lim);
                var _wl = real(_wl);
                var _wc = real(_wc);
                
                if (_lim != 0)
                {
                    var _length = string_length(_value);
                    
                    if (_length > _lim)
                    {
                        file_text_write_string(_file, "limit exceeded: " + string(_key));
                        file_text_writeln(_file);
                    }
                }
                else if (_wl != 0)
                {
                    var _str = string_line_breaks(_value, _wc, _wl + 1);
                    
                    if (_str[_wl] != "")
                    {
                        file_text_write_string(_file, "wrapping exceeded: " + string(_key));
                        file_text_writeln(_file);
                    }
                    else if (global.tooLongWord)
                    {
                        file_text_write_string(_file, "word longer than line: " + string(_key));
                        file_text_writeln(_file);
                    }
                }
                else
                {
                    file_text_write_string(_file, "missing limit: " + string(_key));
                    file_text_writeln(_file);
                }
            }
            
            i--;
        }
    }
    
    show_message("done!");
    file_text_close(_file);
}
