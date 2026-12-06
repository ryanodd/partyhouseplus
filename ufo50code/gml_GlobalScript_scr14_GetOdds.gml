function scr14_GetOdds()
{
    var q1 = currQ[0];
    var q2 = currQ[1];
    var q3 = currQ[2];
    var races1 = q1.races;
    var races2 = q2.races;
    var races3 = q3.races;
    
    if (races1 == 0)
        races1 = 1;
    
    if (races2 == 0)
        races2 = 1;
    
    if (races3 == 0)
        races3 = 1;
    
    var percent1 = round((q1.wins / races1) * 100);
    var percent2 = round((q2.wins / races2) * 100);
    var percent3 = round((q3.wins / races3) * 100);
    percent1 = max(5, percent1);
    percent2 = max(5, percent2);
    percent3 = max(5, percent3);
    
    if (q1.races < 6)
        percent1 = approach(percent1, 50, (6 - q1.races) * 4);
    
    if (q2.races < 6)
        percent2 = approach(percent2, 50, (6 - q2.races) * 4);
    
    if (q3.races < 6)
        percent3 = approach(percent3, 50, (6 - q3.races) * 4);
    
    test[0] = percent1;
    test[1] = percent2;
    test[2] = percent3;
    var totalPercent = percent1 + percent2 + percent3;
    odds[0] = (totalPercent - percent1) / percent1;
    odds[1] = (totalPercent - percent2) / percent2;
    odds[2] = (totalPercent - percent3) / percent3;
    
    for (var i = 0; i < 3; i++)
    {
        odds[i] = round(odds[i]);
        
        if (odds[i] == 0)
            odds[i] = 1;
        
        var maxOdds;
        
        if (currRound == roundsToWin && roundsToWin > 2)
            maxOdds = 10;
        else if (currRound == (roundsToWin - 1) && roundsToWin > 1)
            maxOdds = 9;
        else
            maxOdds = 8;
        
        if (odds[i] > maxOdds)
            odds[i] = maxOdds;
    }
    
    return true;
}
