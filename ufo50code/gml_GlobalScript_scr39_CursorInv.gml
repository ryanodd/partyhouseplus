function scr39_CursorInv()
{
    if (x < invx)
    {
        if (y < (invy + 32))
        {
            with (o39__Game)
            {
                if (arrState == INV_ARROW_STATE_MIDDLE || arrState == INV_ARROW_STATE_END)
                {
                    scrSfx(soundItemCycle, 10);
                    invDispStart -= 6;
                }
            }
        }
        else
        {
            with (o39__Game)
            {
                if (arrState == INV_ARROW_STATE_BEGINNING || arrState == INV_ARROW_STATE_MIDDLE)
                {
                    scrSfx(soundItemCycle, 10);
                    invDispStart += 6;
                }
            }
        }
    }
    else if (state == CURSOR_STATE_LOOK)
    {
        for (i = 0; i < 6; i++)
        {
            if (x > (invx + (i * 48)) && x < (invx + ((i + 1) * 48)))
            {
                j = o39__Game.invDispStart + i;
                var invItem = o39__Game.inv[j];
                
                if (o39__Game.invDispJournalEntries)
                    invItem = o39__Game.invJournal[j];
                
                if (invItem != "")
                {
                    if (scr39_ItemIsJournalEntry(invItem) || invItem == "THE NOTE")
                    {
                        o39__Game.state = STATE_TEXT;
                        
                        if (instance_exists(o39_aKiller))
                        {
                            scr39_SplitString(scrString("not_a_good_time"));
                        }
                        else
                        {
                            o39__Game.currJournal = scr39_ItemGetJournalID(invItem);
                            o39__Game.roomJournal = o39__Game.currRoom;
                            scr39_GotoRoom(ROOM_JOURNAL, GOTO_ROOM_STYLE_ZOOM);
                        }
                    }
                    else if (invItem == "THE JOURNAL ENTRIES")
                    {
                        scrSfx(o39__Game.soundActionDefault, 5);
                        o39__Game.invDispJournalEntries = true;
                        o39__Game.invDispStartPrev = o39__Game.invDispStart;
                        o39__Game.invDispStart = 0;
                    }
                    else if (invItem == "THE BACKPACK")
                    {
                        scrSfx(o39__Game.soundActionDefault, 5);
                        o39__Game.invDispJournalEntries = false;
                        o39__Game.invDispStart = o39__Game.invDispStartPrev;
                    }
                    else
                    {
                        o39__Game.state = STATE_TEXT;
                        scr39_SplitString(scr39_ItemGetDesc(invItem));
                    }
                    
                    break;
                }
            }
        }
    }
    else if (state == CURSOR_STATE_USE)
    {
        for (i = 0; i < 6; i++)
        {
            if (x > (invx + (i * 48)) && x < (invx + ((i + 1) * 48)))
            {
                j = o39__Game.invDispStart + i;
                var invItem = o39__Game.inv[j];
                
                if (o39__Game.invDispJournalEntries)
                    invItem = o39__Game.invJournal[j];
                
                if (invItem != "")
                {
                    if (scr39_ItemIsJournalEntry(invItem) || invItem == "THE NOTE")
                    {
                        o39__Game.state = STATE_TEXT;
                        
                        if (instance_exists(o39_aKiller))
                        {
                            scr39_SplitString(scrString("not_a_good_time"));
                        }
                        else
                        {
                            o39__Game.currJournal = scr39_ItemGetJournalID(invItem);
                            o39__Game.roomJournal = o39__Game.currRoom;
                            scr39_GotoRoom(ROOM_JOURNAL, GOTO_ROOM_STYLE_ZOOM);
                        }
                    }
                    else if (invItem == "THE JOURNAL ENTRIES")
                    {
                        scrSfx(o39__Game.soundActionDefault, 5);
                        o39__Game.invDispJournalEntries = true;
                        o39__Game.invDispStartPrev = o39__Game.invDispStart;
                        o39__Game.invDispStart = 0;
                    }
                    else if (invItem == "THE BACKPACK")
                    {
                        scrSfx(o39__Game.soundActionDefault, 5);
                        o39__Game.invDispJournalEntries = false;
                        o39__Game.invDispStart = o39__Game.invDispStartPrev;
                    }
                    else
                    {
                        scrSfx(o39__Game.soundItemSelect, 30);
                        o39__Game.state = STATE_TEXT_USE_ITEM;
                        o39__Game.item1 = invItem;
                        scr39_SplitString(scrStringVal("use_on_what", scr39_ItemGetName(o39__Game.item1)));
                        break;
                    }
                }
            }
        }
    }
}
