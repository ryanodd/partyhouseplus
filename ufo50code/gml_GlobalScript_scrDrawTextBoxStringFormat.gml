function scrDrawTextBoxStringFormat()
{
    var _a;
    
    for (var i = 6; i < 9; i++)
    {
        if (i < argument_count)
            _a[i - 6] = argument[i];
        else
            _a[i - 6] = "";
    }
    
    var _str = scrStringFormatExt(argument[5], floor(argument[2] / 8) - 4, 3, _a[0], _a[1], _a[2]);
    var _h = argument[3];
    
    if (argument[3] == -1)
        _h = scrDrawTextBoxGetHeight(_str, 32, 16, 3);
    
    if (_h < 64)
        _str[2] = "";
    
    if (_h < 48)
        _str[1] = "";
    
    return scrDrawTextBoxEx(argument[0], argument[1], argument[2], _h, argument[4], _str[0], _str[1], _str[2]);
}
