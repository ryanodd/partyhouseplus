function scrTimeString(arg0)
{
    var _time = scrTimeBreakdown(arg0);
    var strHours;
    
    if (_time[0] > 9999)
        strHours = "9999";
    else
        strHours = string(_time[0]);
    
    var strMins;
    
    if (_time[1] < 10)
        strMins = "0" + string(_time[1]);
    else
        strMins = string(_time[1]);
    
    var strSecs;
    
    if (_time[2] < 10)
        strSecs = "0" + string(_time[2]);
    else
        strSecs = string(_time[2]);
    
    var strMils;
    
    if (_time[3] < 10)
        strMils = "00" + string(_time[3]);
    else if (_time[3] < 100)
        strMils = "0" + string(_time[3]);
    else
        strMils = string(_time[3]);
    
    return strHours + ":" + strMins + ":" + strSecs + "." + strMils;
}
