function scr36_RefreshCharActions(arg0)
{
    var size, ds;
    
    if (arg0 == 0)
    {
        ds = deck[cp];
        size = ds_list_size(deck[cp]);
    }
    else
    {
        ds = party;
        size = ds_list_size(party);
    }
    
    for (var i = 0; i < size; i++)
    {
        var currCard = ds_list_find_value(ds, i);
        currCard.bounce = abs(currCard.bounce);
        currCard.peek = abs(currCard.peek);
        currCard.phone = abs(currCard.phone);
        currCard.reshuffle = abs(currCard.reshuffle);
        currCard.photo = abs(currCard.photo);
        currCard.matchmaker = abs(currCard.matchmaker);
        currCard.reform = abs(currCard.reform);
        currCard.upgrade = abs(currCard.upgrade);
        currCard.magicSwap = abs(currCard.magicSwap);
        currCard.greet = abs(currCard.greet);
        
        if (arg0 == 0)
        {
            currCard.refresh = abs(currCard.refresh);
            
            if (currCard.reformed)
            {
                currCard.troublemaker = true;
                currCard.reformed = false;
            }
        }
    }
}
