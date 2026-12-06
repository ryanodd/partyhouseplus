function scr14_GetStable()
{
    stable[0] = -4;
    stable[1] = -4;
    stableRetired[0] = true;
    stableRetired[1] = true;
    var j = 0;
    
    for (var i = 0; i < NUM_QUIBBLES; i++)
    {
        if (ds_list_find_value(quibbles, i).sponsor == currPlayer)
        {
            stable[j] = ds_list_find_value(quibbles, i);
            var k = deckIndex - 3;
            
            while (k < (roundsToWin * 3))
            {
                if (ds_list_find_value(quibbleDeck, k) == ds_list_find_value(quibbles, i))
                    stableRetired[j] = false;
                
                k++;
            }
            
            j++;
            
            if (j > 1)
                break;
        }
    }
}
