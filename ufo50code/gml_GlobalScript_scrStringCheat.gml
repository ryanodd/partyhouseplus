function scrStringCheat(arg0)
{
    var _str = scrStringManual(arg0, 0);
    _str = string_copy(_str, 1, 8);
    
    while (string_length(_str) < 8)
        _str += "!";
    
    return _str;
}
