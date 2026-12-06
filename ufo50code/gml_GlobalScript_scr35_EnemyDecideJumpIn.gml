function scr35_EnemyDecideJumpIn(arg0, arg1, arg2)
{
    if (inForeground)
        return false;
    
    if (jumpInTime != 0)
        return false;
    
    if (state > 2)
        return false;
    
    if (state == UnknownEnum.Value_m99)
        return false;
    
    var _foeLimit = arg0;
    var _hpSumThresh = arg1;
    var _noSameThresh = arg2;
    var _foeCount = 0;
    var _foeSameCount = 0;
    var _foeHPSum = 0;
    var _allFull = true;
    
    with (o35__Enemy)
    {
        if (inForeground || state == UnknownEnum.Value_7 || state == UnknownEnum.Value_8)
        {
            if (object_index == o35_eBroodQueenArm)
            {
            }
            else if (object_index == o35_eAbyssLordGem)
            {
            }
            else
            {
                if (hp < hpMax)
                    _allFull = false;
                
                if (_noSameThresh > 0 && object_index == other.object_index)
                {
                    if (++_foeSameCount >= _noSameThresh)
                        return false;
                }
                else
                {
                    if (++_foeCount >= _foeLimit)
                        return false;
                    
                    if (hp > (hpMax * 0.75))
                        _foeHPSum += 1;
                    else if (hp > (hpMax * 0.15))
                        _foeHPSum += (hp / hpMax);
                }
            }
        }
    }
    
    if (_allFull && _foeCount > 0)
        return false;
    
    if (_foeHPSum > 0 && _foeHPSum >= _hpSumThresh)
        return false;
    
    with (instance_place(x, y + 16, o35__Enemy))
    {
        if (inForeground)
            return false;
    }
    
    state = UnknownEnum.Value_7;
    animCount = 30;
    trace("Jumping in!", "foeCount", _foeCount, _foeLimit, "HPSum", _foeHPSum, _hpSumThresh);
    return true;
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_7 = 7,
    Value_8
}
