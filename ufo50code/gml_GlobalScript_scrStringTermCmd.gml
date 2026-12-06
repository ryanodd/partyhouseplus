function scrStringTermCmd(arg0)
{
    var _str = scrStringManual(arg0, 0);
    _str = string_copy(_str, 1, 4);
    
    while (string_length(_str) < 4)
        _str += "!";
    
    return _str;
}
