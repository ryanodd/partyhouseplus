function scr02_CreateUnit(arg0, arg1, arg2)
{
    var unitObj;
    
    if (arg0 <= RED_SHIELDMEN)
        unitObj = instance_create(arg1, arg2, o02__UnitRed);
    else
        unitObj = instance_create(arg1, arg2, o02__UnitBlue);
    
    if (verify(unitObj))
    {
        unitObj.type = arg0;
        
        if (arg0 == RED_GRUNTS || arg0 == BLUE_GRUNTS)
        {
            unitObj.hp = 3;
            unitObj.damage = 1;
        }
        else if (arg0 == RED_ARCHERS || arg0 == BLUE_ARCHERS)
        {
            unitObj.hp = 2;
            unitObj.damage = 1;
        }
        else if (arg0 == RED_CAVALRY || arg0 == BLUE_CAVALRY)
        {
            unitObj.hp = 3;
            unitObj.damage = 1;
            unitObj.doubleMove = true;
        }
        else if (arg0 == RED_ASSASSINS || arg0 == BLUE_ASSASSINS)
        {
            unitObj.hp = 2;
            unitObj.damage = 1;
        }
        else if (arg0 == RED_SPEARMEN || arg0 == BLUE_SPEARMEN)
        {
            unitObj.hp = 3;
            unitObj.damage = 1;
            unitObj.hasSpear = true;
        }
        else if (arg0 == RED_KAMIKAZE || arg0 == BLUE_KAMIKAZE)
        {
            unitObj.hp = 2;
            unitObj.damage = 1;
        }
        else if (arg0 == RED_SHIELDMEN || arg0 == BLUE_SHIELDMEN)
        {
            unitObj.hp = 5;
            unitObj.damage = 0;
        }
        else if (arg0 == RED_HERO || arg0 == BLUE_HERO)
        {
            unitObj.hp = 5;
            unitObj.damage = 1;
            unitObj.promoted = 80;
            unitObj.doubleMove = true;
            unitObj.hasSpear = true;
        }
        
        unitObj.oldHP = unitObj.hp;
        return unitObj;
    }
    else
    {
        return -4;
    }
}
