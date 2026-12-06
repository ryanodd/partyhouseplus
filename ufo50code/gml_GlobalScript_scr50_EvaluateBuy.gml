function scr50_EvaluateBuy(arg0, arg1)
{
    var insert = instance_create(-32, -32, o50_Buy);
    
    if (!verify(insert))
        return false;
    
    insert.xPos = arg0;
    insert.yPos = arg1;
    insert.val = holdValue[arg0][arg1];
    
    if (insert.val < 1)
        insert.val = 1;
    
    if (ds_list_size(potBuys) == 0)
    {
        ds_list_insert(potBuys, 0, insert);
        return true;
    }
    
    for (var ii = 0; ii < ds_list_size(potBuys); ii++)
    {
        var buyHere = ds_list_find_value(potBuys, ii);
        
        if (verify(buyHere))
        {
            if (insert.val > buyHere.val)
            {
                ds_list_insert(potBuys, ii, insert);
                return true;
            }
        }
    }
    
    ds_list_add(potBuys, insert);
    return true;
}
