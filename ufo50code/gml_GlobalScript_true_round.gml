function true_round(arg0)
{
    var _floor_num = floor(arg0);
    
    if ((arg0 - _floor_num) < 0.5)
        return _floor_num;
    else
        return ceil(arg0);
}
