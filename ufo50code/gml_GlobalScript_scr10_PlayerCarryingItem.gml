function scr10_PlayerCarryingItem(arg0, arg1 = -99)
{
    for (var i = 0; i < array_length(o10_Game.carry); i++)
    {
        var _carried = o10_Game.carry[i];
        
        if (is_struct(_carried))
        {
            if (_carried.item_type == arg0)
                return true;
            else if (_carried.item_id == arg1)
                return true;
        }
    }
    
    return false;
}
