event_inherited();

if (triggered && !verify(oTextBox))
{
    saveState[0] = 1;
    
    with (o51_DoorLockedAbove)
        saveState[0] = 1;
    
    with (o51_Game)
        waiting = false;
    
    scr51_ReconcileThings();
    triggered = false;
}
