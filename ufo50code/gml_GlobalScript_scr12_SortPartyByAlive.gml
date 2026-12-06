function scr12_SortPartyByAlive()
{
    var numDead = 0;
    
    for (i = 0; i < numPlayers; i++)
    {
        if (party[i].hp < 1)
            numDead += 1;
        
        tempParty[i] = party[i];
        tBattleParty[i] = battleParty[i];
        tx[i] = party[i].x;
        ty[i] = party[i].y;
        tdir[i] = party[i].dir;
    }
    
    if (numDead > 0)
    {
        for (i = 0; i < numPlayers; i++)
            party[i] = -4;
        
        n = 0;
        j = 0;
        
        for (i = 0; i < numPlayers; i++)
        {
            if (tempParty[i].hp > 0)
            {
                party[j] = tempParty[i];
                battleParty[j] = tBattleParty[i];
                j += 1;
            }
        }
        
        for (i = 0; i < numPlayers; i++)
        {
            if (tempParty[i].hp < 1)
            {
                party[j] = tempParty[i];
                battleParty[j] = tBattleParty[i];
                j += 1;
            }
        }
        
        with (party[0])
        {
            following = -4;
            partyID = 0;
        }
        
        for (i = 0; i < numPlayers; i++)
        {
            party[i].partyID = i;
            party[i].x = tx[i];
            party[i].y = ty[i];
            party[i].dir = tdir[i];
            
            if (i > 0)
            {
                var prevPlayer = party[i - 1];
                party[i].following = prevPlayer;
                prevPlayer.followedBy = party[i].id;
            }
            
            if (i == (numPlayers - 1))
                party[i].followedBy = -4;
        }
    }
}
