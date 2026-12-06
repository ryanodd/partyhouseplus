function scrGetRecord(arg0, arg1)
{
    if (arg0 < 1 || arg0 > global.NUM_GAMES)
        return "BAD GAME ID";
    
    var _value;
    
    if (arg1)
        _value = scrReadStringManual(0, "postGoldRecord" + string(arg0), "");
    else
        _value = scrReadStringManual(0, "preGoldRecord" + string(arg0), "");
    
    if (_value != "")
    {
        if (arg1)
            return scrStringManualVal("post_gold_record", arg0, _value);
        else
            return scrStringManualVal("pre_gold_record", arg0, _value);
    }
    else if (arg1)
    {
        return scrReadStringManual(0, "cherryProgress" + string(arg0), "");
    }
    else
    {
        return scrReadStringManual(0, "goldProgress" + string(arg0), "");
    }
}
