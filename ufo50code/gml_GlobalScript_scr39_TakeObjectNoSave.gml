function scr39_TakeObjectNoSave(arg0)
{
    if (scr39_ItemIsJournalEntry(arg0))
        o39__Game.invNumJournalEntries += 1;
    
    if (scr39_ItemIsJournalEntry(arg0) && o39__Game.invNumJournalEntries > 1)
    {
        if (o39__Game.invNumJournalEntries == 2)
        {
            o39__Game.invJournal[0] = "THE BACKPACK";
            var _itemInvSlot = 0;
            
            for (i = 0; i < o39__Game.invSizeMax; i++)
            {
                if (scr39_ItemIsJournalEntry(o39__Game.inv[i]))
                {
                    o39__Game.invLastSlotFilled = i;
                    o39__Game.invJournal[1] = o39__Game.inv[i];
                    o39__Game.inv[i] = "THE JOURNAL ENTRIES";
                    _itemInvSlot = i;
                    break;
                }
            }
            
            for (i = 0; i < o39__Game.invSizeMax; i++)
            {
                if (o39__Game.inv[i] == "THE JOURNAL ENTRIES")
                {
                    o39__Game.invNewestSlotFilled = i;
                    break;
                }
            }
            
            o39__Game.invDispStart = floor(_itemInvSlot / 6) * 6;
            o39__Game.invJournal[2] = arg0;
        }
        else
        {
            for (i = 0; i < o39__Game.invSizeMax; i++)
            {
                if (o39__Game.invJournal[i] == "")
                {
                    o39__Game.invJournal[i] = arg0;
                    break;
                }
            }
            
            for (i = 0; i < o39__Game.invSizeMax; i++)
            {
                if (o39__Game.inv[i] == "THE JOURNAL ENTRIES")
                {
                    o39__Game.invDispStart = floor(i / 6) * 6;
                    o39__Game.invNewestSlotFilled = i;
                    break;
                }
            }
        }
        
        with (o39__Game)
        {
            alarm[0] = 10;
            newItemBlinkTimer = newItemBlinkTimerMax;
        }
    }
    else
    {
        o39__Game.invDispJournalEntries = false;
        
        for (i = 0; i < o39__Game.invSizeMax; i++)
        {
            if (o39__Game.inv[i] == "")
            {
                o39__Game.inv[i] = arg0;
                o39__Game.invNewestSlotFilled = i;
                break;
            }
        }
        
        if (arg0 == "THE CROSSBOW BOLT")
            o39__Game.killerMeet = 3;
        
        o39__Game.invDispStart = floor(o39__Game.invNewestSlotFilled / 6) * 6;
        o39__Game.invLastSlotFilled = 0;
        o39__Game.invNumItems = 0;
        
        for (i = 0; i < o39__Game.invSizeMax; i++)
        {
            if (o39__Game.inv[i] != "")
            {
                o39__Game.invNumItems++;
                o39__Game.invLastSlotFilled = i;
            }
        }
        
        with (o39__Game)
        {
            alarm[0] = 10;
            newItemBlinkTimer = newItemBlinkTimerMax;
        }
        
        scr39_RecordItem(arg0);
    }
}
