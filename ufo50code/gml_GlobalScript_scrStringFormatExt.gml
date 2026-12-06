function scrStringFormatExt()
{
    var _text = scrString(argument[0]);
    var _w = argument[1];
    var _l = argument[2];
    var _f;
    
    if (argument_count > 3)
    {
        for (var i = 4; i < 12; i++)
        {
            if (argument_count > (i - 1))
                _f[i - 4] = argument[i - 1];
            else
                _f[i - 4] = "";
        }
    }
    else
    {
        for (var i = 4; i < 12; i++)
            _f[i - 4] = "";
    }
    
    return string_line_breaks(scrStringFormat(_text, _f[0], _f[1], _f[2], _f[3], _f[4], _f[5], _f[6], _f[7]), _w, _l);
}
