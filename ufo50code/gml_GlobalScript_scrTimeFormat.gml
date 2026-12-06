function scrTimeFormat(arg0, arg1)
{
    var _time = scrTimeBreakdown(arg0);
    var _timeStr = "";
    
    if (arg1 == 0)
    {
        return _timeStr;
    }
    else if (arg1 > 0)
    {
        if (_time[0] < 10)
            _timeStr += ("0" + string(_time[0]));
        else
            _timeStr += string(_time[0]);
        
        if (arg1 == 1)
            return _timeStr;
        
        _timeStr += ":";
        
        if (_time[1] < 10)
            _timeStr += ("0" + string(_time[1]));
        else
            _timeStr += string(_time[1]);
        
        if (arg1 == 2)
            return _timeStr;
        
        _timeStr += ":";
        
        if (_time[2] < 10)
            _timeStr += ("0" + string(_time[2]));
        else
            _timeStr += string(_time[2]);
        
        if (arg1 == 3)
            return _timeStr;
        
        _timeStr += ".";
        
        if (_time[3] < 10)
            _timeStr += ("0" + string(_time[3]));
        else
            _timeStr += string(_time[3]);
        
        return _timeStr;
    }
    else if (arg1 == -1)
    {
        if (_time[0] < 10)
            _timeStr += ("0" + string(_time[0]));
        else
            _timeStr += string(_time[0]);
        
        return _timeStr;
    }
    else if (arg1 == -2)
    {
        if (_time[1] < 10)
            _timeStr += ("0" + string(_time[1]));
        else
            _timeStr += string(_time[1]);
        
        return _timeStr;
    }
    else if (arg1 == -3)
    {
        if (_time[2] < 10)
            _timeStr += ("0" + string(_time[2]));
        else
            _timeStr += string(_time[2]);
        
        return _timeStr;
    }
    else if (arg1 == -4)
    {
        if (_time[3] < 10)
            _timeStr += ("0" + string(_time[3]));
        else
            _timeStr += string(_time[3]);
        
        return _timeStr;
    }
    else
    {
        return _timeStr;
    }
}
