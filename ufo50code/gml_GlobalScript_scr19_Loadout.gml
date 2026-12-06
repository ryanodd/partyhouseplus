function scr19_Loadout()
{
    var loadItemCount = 0;
    var itemTotal = ds_grid_width(item);
    
    for (var i = 0; i < itemTotal; i++)
    {
        if (global.g19_invStock[i] > 0)
        {
            itemListLoad[loadItemCount] = i;
            loadItemCount++;
        }
    }
    
    if (loadItemCount != 0)
        return itemListLoad;
    else
        return -1;
}
