function scr39_ItemIsJournalEntry(arg0)
{
    if (scr39_ItemGetID(arg0) >= scr39_ItemGetID("THE JOURNAL ENTRY 1") && scr39_ItemGetID(arg0) <= scr39_ItemGetID("THE JOURNAL ENTRY 18"))
        return true;
    else
        return false;
}
