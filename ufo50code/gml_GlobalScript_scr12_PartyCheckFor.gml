function scr12_PartyCheckFor(arg0)
{
    for (i = 0; i < o12__Game.numPlayers; i++)
    {
        if (o12__Game.party[i].type == arg0)
        {
            if (o12__Game.party[i].hp < 1)
                return (i * -1) - 1;
            else
                return i;
        }
    }
    
    return -99;
}
