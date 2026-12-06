function scr35_EnemySetAttackTraits()
{
    trace("enemySetAttackTraits");
    var _n = undefined;
    var _m = 0;
    var _l = undefined;
    var _attackTraitsCount;
    
    for (var i = 0; i < argument_count; i++)
    {
        if (is_real(argument[i]))
        {
            _n = argument[i];
            _attackTraitsCount[_n] = 0;
            continue;
        }
        else if (_n != undefined && is_string(argument[i]))
        {
            _attackTraitsCount[_n] += 1;
        }
    }
    
    trace("attackTraitsCount", _attackTraitsCount);
    
    if (_n == undefined)
        exit;
    
    for (var i = 0; i < argument_count; i++)
    {
        trace(argument[i]);
        
        if (is_real(argument[i]))
        {
            _n = argument[i];
            _m = 0;
            _l = array_create(_attackTraitsCount[_n]);
            continue;
        }
        else if (is_string(argument[i]))
        {
            _l[_m] = argument[i];
            _m++;
            ds_list_set(attackTraits, _n, _l);
            trace(_l);
        }
    }
    
    for (var i = 0; i < array_length(attackKind); i++)
    {
        trace("attackTraits(pre)", i, ds_list_find_value(attackTraits, i));
        
        if (!is_array(ds_list_find_value(attackTraits, i)))
            ds_list_set(attackTraits, i, array_create(0));
        
        trace("attackTraits(fin)", i, ds_list_find_value(attackTraits, i));
    }
}
