function scrGetGoal(arg0, arg1)
{
    if (arg0 < 1 || arg0 > global.NUM_GAMES)
        return "BAD GAME ID";
    
    if (arg1 != global.GOLD_WIN && arg1 != global.CHERRY_WIN && arg1 != global.GARDEN_WIN)
        return "BAD WIN TYPE";
    
    var _value;
    
    if (arg1 == global.GOLD_WIN)
        _value = scrReadStringManual(0, "valueGoldGoal" + string(arg0), "");
    else if (arg1 == global.CHERRY_WIN)
        _value = scrReadStringManual(0, "valueCherryGoal" + string(arg0), "");
    else if (arg1 == global.GARDEN_WIN)
        _value = scrReadStringManual(0, "valueGardenGoal" + string(arg0), "");
    
    if (_value != "")
    {
        if (arg1 == global.GOLD_WIN)
            return scrStringManualVal("gold_goal", arg0, _value);
        else if (arg1 == global.CHERRY_WIN)
            return scrStringManualVal("cherry_goal", arg0, _value);
        else if (arg1 == global.GARDEN_WIN)
            return scrStringManualVal("garden_goal", arg0, _value);
    }
    else if (arg1 == global.GOLD_WIN)
    {
        return scrReadStringManual(0, "descGoldGoal" + string(arg0), "");
    }
    else if (arg1 == global.CHERRY_WIN)
    {
        return scrReadStringManual(0, "descCherryGoal" + string(arg0), "");
    }
    else if (arg1 == global.GARDEN_WIN)
    {
        return scrReadStringManual(0, "descGardenGoal" + string(arg0), "");
    }
}
