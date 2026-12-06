function scrQuantize()
{
    var _MODE_ROUND = 0;
    var _MODE_FLOOR = 1;
    var _MODE_CEIL = 2;
    var _value = argument[0];
    var _multiple = argument[1];
    var _mode = _MODE_ROUND;
    
    if (argument_count > 2)
        _mode = argument[2];
    
    if (_mode == _MODE_ROUND)
        return true_round(_value / _multiple) * _multiple;
    
    if (_mode == _MODE_FLOOR)
    {
        if (_value >= 0)
            return _value - (_value % _multiple);
        else
            return floor(_value / _multiple) * _multiple;
    }
    
    if (_mode == _MODE_CEIL)
        return ceil(_value / _multiple) * _multiple;
}
