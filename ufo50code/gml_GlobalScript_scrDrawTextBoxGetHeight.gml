function scrDrawTextBoxGetHeight(arg0, arg1, arg2, arg3)
{
    var _str = arg0;
    var _h_min = arg1;
    var _h_inc = arg2;
    var _lines = arg3;
    var _h_cur = _h_min;
    
    for (var i = 1; i < _lines; i++)
    {
        if (_str[i] != "")
            _h_cur = _h_min + (_h_inc * i);
    }
    
    return _h_cur;
}
