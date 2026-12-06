function scr36_GetPrestige()
{
    if (ds_list_empty(party))
        return 0;
    
    var prest = 0;
    
    for (var i = 0; i < ds_list_size(party); i++)
        prest += ds_list_find_value(party, i).prestige;
    
    return prest;
}
