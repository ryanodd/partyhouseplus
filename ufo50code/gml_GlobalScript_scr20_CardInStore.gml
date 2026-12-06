function scr20_CardInStore(arg0)
{
    if (!is_array(store))
        return false;
    
    var cardName = arg0;
    var cardInStore = false;
    
    for (var k = 0; k < array_length(store); k++)
    {
        if (verify(store[k]))
        {
            if (store[k].name == cardName)
                cardInStore = true;
        }
    }
    
    return cardInStore;
}
