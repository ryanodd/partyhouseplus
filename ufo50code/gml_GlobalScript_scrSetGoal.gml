function scrSetGoal(arg0, arg1)
{
    if (arg0 != global.GOLD_WIN && arg0 != global.CHERRY_WIN && arg0 != global.GARDEN_WIN)
        return false;
    
    if (arg0 == global.GOLD_WIN)
        scrWriteStringManual(0, "valueGoldGoal" + string(global.currGameID), string(arg1));
    else if (arg0 == global.CHERRY_WIN)
        scrWriteStringManual(0, "valueCherryGoal" + string(global.currGameID), string(arg1));
    else if (arg0 == global.GARDEN_WIN)
        scrWriteStringManual(0, "valueGardenGoal" + string(global.currGameID), string(arg1));
    
    return true;
}
