function scr38_NpcItemSet()
{
    var _nItemPoolSize = argument_count;
    var _unique = false;
    var _item;
    
    while (!_unique)
    {
        _unique = true;
        _item = argument[scrIRandom(_nItemPoolSize - 1)];
        
        for (var i = 0; i < itemTot; i++)
        {
            if (_item == item[i])
            {
                _unique = false;
                break;
            }
        }
    }
    
    item[itemTot] = _item;
    price[itemTot] = priceDefault[_item];
    itemTot++;
}
