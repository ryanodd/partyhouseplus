function scrDrawTextBoxStringOpened(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var _str = string_line_breaks(scrString(arg5), floor(arg2 / 8) - 4, 3);
    var _h = arg3;
    
    if (arg3 == -1)
        _h = scrDrawTextBoxGetHeight(_str, 32, 16, 3);
    
    if (_h < 64)
        _str[2] = "";
    
    if (_h < 48)
        _str[1] = "";
    
    return scrDrawTextBoxOpenedEx(arg0, arg1, arg2, _h, arg4, _str[0], _str[1], _str[2]);
}
