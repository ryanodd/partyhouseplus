function scr36_GetTrouble()
{
    if (ds_list_empty(party))
        return 0;
    
    var peace = 0;
    
    for (var i = 0; i < ds_list_size(party); i++)
        peace += ds_list_find_value(party, i).peacekeeper;
    
    var trouble = 0;
    
    for (var i = 0; i < ds_list_size(party); i++)
        trouble += ds_list_find_value(party, i).troublemaker;
    
    var _diff = trouble - peace;
    return _diff;
}
