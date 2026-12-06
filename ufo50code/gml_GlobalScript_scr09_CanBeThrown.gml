function scr09_CanBeThrown(arg0)
{
    var targetChar = arg0;
    
    if (targetChar.animState != UnknownEnum.Value_15 && targetChar.animState != UnknownEnum.Value_16 && targetChar.hp > 0 && targetChar.z < 32 && !targetChar.planted)
        return true;
    else
        return false;
}

enum UnknownEnum
{
    Value_15 = 15,
    Value_16
}
