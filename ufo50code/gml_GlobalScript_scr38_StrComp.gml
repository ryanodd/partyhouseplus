function scr38_StrComp(arg0, arg1)
{
    var _txt = array_create(0);
    
    for (var i = 0; i < array_length(arg0); i++)
        _txt[array_length(_txt)] = arg0[i];
    
    for (var i = 0; i < array_length(arg1); i++)
        _txt[array_length(_txt)] = arg1[i];
    
    return _txt;
}
