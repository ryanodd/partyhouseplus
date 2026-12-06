function scr35_EnemyDecideJumpOut(arg0, arg1, arg2, arg3)
{
    if (!inForeground)
        return false;
    
    if (jumpInTime != 0)
        return false;
    
    if (state > 1)
        return false;
    
    if (state == UnknownEnum.Value_m99)
        return false;
    
    var _foeLimit = arg0;
    var _hpThresh = arg1;
    var _onlySame = arg2;
    var _swapFoe = arg3;
    var _foeCount = 0;
    var _jumpOut = false;
    
    with (o35__Enemy)
    {
        if (inForeground && state != UnknownEnum.Value_7 && state != UnknownEnum.Value_8 && id != other.id)
        {
            if (object_index == o35_eBroodQueenArm)
            {
            }
            else if (object_index == o35_eAbyssLordGem)
            {
            }
            else
            {
                _foeCount++;
                
                if (_foeCount > 1)
                {
                    _jumpOut = true;
                    break;
                }
            }
        }
    }
    
    if (!_jumpOut && hp > _hpThresh)
        return false;
    
    with (o35__Enemy)
    {
        if (!inForeground && state != UnknownEnum.Value_8)
        {
            if (object_index == o35_eBroodQueenArm)
            {
            }
            else if (object_index == o35_eAbyssLordGem)
            {
            }
            else if ((_onlySame && object_index == other.object_index) || !_onlySame)
            {
                _jumpOut = true;
                break;
            }
        }
    }
    
    if (place_meeting(x, y - 16, o35__Enemy) && !_swapFoe)
        _jumpOut = false;
    
    if (!_jumpOut)
        return false;
    
    state = UnknownEnum.Value_8;
    animCount = 30;
    
    if (_swapFoe)
    {
        with (instance_place(x, y - 16, o35__Enemy))
        {
            if (object_index == o35_eBroodQueenArm)
                continue;
            
            if (object_index == o35_eAbyssLordGem)
                continue;
            
            if (!inForeground && ((_onlySame && object_index == other.object_index) || !_onlySame))
            {
                if (state != UnknownEnum.Value_7 && state != UnknownEnum.Value_8)
                {
                    state = UnknownEnum.Value_7;
                    animCount = 30;
                }
            }
        }
    }
    
    return true;
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_7 = 7,
    Value_8
}
