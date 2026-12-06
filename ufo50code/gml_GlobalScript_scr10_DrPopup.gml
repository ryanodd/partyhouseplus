function scr10_DrPopup(arg0, arg1, arg2, arg3)
{
    var _text = arg0;
    var _info;
    _info[0] = _text[0];
    _info[1] = _text[1];
    _info[2] = arg1;
    
    if (arg2 == -1)
        _info[3] = string_length(_text[0] + _text[1]) * 5;
    else
        _info[3] = arg2;
    
    with (o10_Game)
    {
        if (arg3)
            ds_queue_clear(dialog_queue);
        
        ds_queue_enqueue(dialog_queue, _info);
    }
}
