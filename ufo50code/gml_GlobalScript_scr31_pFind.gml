function scr31_pFind(arg0, arg1, arg2)
{
    var _MODE_CLOSEST = 0;
    var _MODE_RANDOM = 1;
    var _x = arg0;
    var _y = arg1;
    var _mode = arg2;
    
    if (instance_number(oPlayer) == 0)
        return -1;
    
    if (_mode == _MODE_CLOSEST)
        return instance_nearest(_x, _y, oPlayer);
    
    if (_mode == _MODE_RANDOM)
    {
        var _ptot = instance_number(oPlayer);
        return instance_find(oPlayer, scrIRandom(_ptot - 1));
    }
}
