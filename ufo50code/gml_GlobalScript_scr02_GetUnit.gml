function scr02_GetUnit(arg0, arg1, arg2)
{
    var _unitDied = instance_position(arg0, arg1, arg2);
    
    if (verify(_unitDied) && !_unitDied.dead && !_unitDied.attackedCastle)
        return _unitDied;
    else
        return -4;
}
