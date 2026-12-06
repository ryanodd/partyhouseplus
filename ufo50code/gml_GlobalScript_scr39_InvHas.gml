function scr39_InvHas(arg0)
{
    if (scr39_ItemIsJournalEntry(arg0) && o39__Game.invNumJournalEntries > 1)
    {
        for (i = 0; i < o39__Game.invSizeMax; i++)
        {
            if (o39__Game.invJournal[i] == arg0)
                return true;
        }
    }
    else
    {
        for (i = 0; i < o39__Game.invSizeMax; i++)
        {
            if (o39__Game.inv[i] == arg0)
                return true;
        }
    }
    
    return false;
}
