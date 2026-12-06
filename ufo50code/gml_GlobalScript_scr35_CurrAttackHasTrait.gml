function scr35_CurrAttackHasTrait(arg0)
{
    if (state == UnknownEnum.Value_3)
    {
        if (ds_list_size(attackTraits) > 0)
        {
            var _f = ds_list_find_value(attackTraits, attackCurr);
            
            for (var _i = 0; _i < array_length(_f); _i++)
            {
                if (_f[_i] == arg0)
                    return true;
            }
        }
    }
    
    return false;
}

enum UnknownEnum
{
    Value_3 = 3
}
