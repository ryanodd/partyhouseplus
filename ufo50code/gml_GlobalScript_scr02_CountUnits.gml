function scr02_CountUnits(arg0)
{
    var unitCount = 0;
    var unitType = arg0;
    
    if (unitType <= RED_SHIELDMEN)
    {
        with (o02__UnitRed)
        {
            if (type == unitType)
                unitCount++;
        }
    }
    else
    {
        with (o02__UnitBlue)
        {
            if (type == unitType)
                unitCount++;
        }
    }
    
    return unitCount;
}
