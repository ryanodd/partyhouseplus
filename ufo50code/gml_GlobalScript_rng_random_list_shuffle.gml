function rng_random_list_shuffle(arg0)
{
    var items = arg0;
    var i = ds_list_size(items);
    
    while (i > 1)
    {
        i = i - 1;
        var j = rng_random_int(0, i);
        var f = ds_list_find_value(items, j);
        ds_list_set(items, j, ds_list_find_value(items, i));
        ds_list_set(items, i, f);
    }
    
    return items;
}
