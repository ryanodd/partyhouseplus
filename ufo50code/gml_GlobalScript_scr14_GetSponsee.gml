function scr14_GetSponsee()
{
    sponsee[0] = -4;
    sponsee[1] = -4;
    sponsee[2] = -4;
    scrShuffle(quibbles);
    var listPos = 0;
    var sponseeNum = 0;
    
    do
    {
        var inCurrentRace = false;
        
        if (ds_list_find_value(quibbles, listPos) == currQ[0] || ds_list_find_value(quibbles, listPos) == currQ[1] || ds_list_find_value(quibbles, listPos) == currQ[2])
            inCurrentRace = true;
        
        var alreadySponsored = false;
        
        if (ds_list_find_value(quibbles, listPos).sponsor != -1)
            alreadySponsored = true;
        
        var inFutureRace = false;
        
        for (var j = deckIndex; j < (roundsToWin * 3); j++)
        {
            if (ds_list_find_value(quibbleDeck, j) == ds_list_find_value(quibbles, listPos))
                inFutureRace = true;
        }
        
        if (!inCurrentRace && !alreadySponsored && inFutureRace)
        {
            sponsee[sponseeNum] = ds_list_find_value(quibbles, listPos);
            listPos++;
            sponseeNum++;
        }
        else
        {
            listPos++;
        }
    }
    until (sponseeNum == 3 || listPos == NUM_QUIBBLES);
    
    sponseeCost[0] = 0;
    sponseeCost[1] = 0;
    sponseeCost[2] = 0;
    
    for (var j = 0; j < 3; j++)
    {
        if (sponsee[j] != -4)
        {
            var wp = 0;
            
            if (sponsee[j].races > 0)
            {
                wp = sponsee[j].wins / sponsee[j].races;
                wp *= 100;
            }
            
            sponseeCost[j] = round(sponsee[j].qSpeed + wp);
        }
    }
    
    return sponseeNum;
}
