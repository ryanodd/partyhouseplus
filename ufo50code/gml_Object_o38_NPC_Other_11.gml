for (var i = 0; i < itemTot; i++)
{
    if (item[i] == -1)
        continue;
    
    if (!global.g38_item[item[i]] || item[i] == ITEM_SCROLL)
        itemAvailable[i] = true;
}
