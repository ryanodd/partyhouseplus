if (invDispJournalEntries)
{
    if (invDispStart == 0)
    {
        if (invNumJournalEntries < 6)
            arrState = INV_ARROW_STATE_DISABLED;
        else
            arrState = INV_ARROW_STATE_BEGINNING;
    }
    else if ((invNumJournalEntries - invDispStart) < 6)
    {
        arrState = INV_ARROW_STATE_END;
    }
    else
    {
        arrState = INV_ARROW_STATE_MIDDLE;
    }
}
else if (invDispStart == 0)
{
    if (invLastSlotFilled < 6)
        arrState = INV_ARROW_STATE_DISABLED;
    else
        arrState = INV_ARROW_STATE_BEGINNING;
}
else if ((invLastSlotFilled - invDispStart) < 6)
{
    arrState = INV_ARROW_STATE_END;
}
else
{
    arrState = INV_ARROW_STATE_MIDDLE;
}
