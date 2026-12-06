function scrJSONtoCSV(arg0, arg1)
{
    var _struct = scrReadJSON(arg1);
    var _array = struct_get_from_hash(_struct, variable_get_hash("ordered_array"));
    var _filename = "csv\\" + arg0;
    var _file = file_text_open_write(_filename);
    file_text_write_string(_file, "STRING ID,TEXT,CHARACTER LIMIT,LINE LIMIT,CHARACTERS PER LINE");
    file_text_writeln(_file);
    
    for (var i = 0; i < array_length(_array); i++)
    {
        var _name = _array[i][0];
        var _value = _array[i][1];
        _value = "\"" + _value + "\"";
        
        if (string_ends_with(_name, "_lim") || string_ends_with(_name, "_wl") || string_ends_with(_name, "_wc"))
            continue;
        
        var _lim = variable_struct_get(_struct, _name + "_lim");
        var _wl, _wc;
        
        if (is_undefined(_lim))
        {
            _lim = "0";
            _wl = variable_struct_get(_struct, _name + "_wl");
            
            if (is_undefined(_wl))
                _wl = struct_get_from_hash(_struct, variable_get_hash("default_wl"));
            
            if (is_undefined(_wl))
                _wl = "0";
            
            _wc = variable_struct_get(_struct, _name + "_wc");
            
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
        
        file_text_write_string(_file, _name + ",");
        file_text_write_string(_file, _value + ",");
        file_text_write_string(_file, _lim + ",");
        file_text_write_string(_file, _wl + ",");
        file_text_write_string(_file, _wc);
        file_text_writeln(_file);
    }
    
    file_text_close(_file);
    return true;
}
