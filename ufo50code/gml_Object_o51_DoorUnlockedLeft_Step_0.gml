event_inherited();

if (triggered && !verify(oTextBox))
{
    saveState[0] = 1;
    
    with (o51_DoorLockedRight)
    {
        if (lockID == other.lockID)
            saveState[0] = 1;
    }
    
    with (o51_Game)
        waiting = false;
    
    scr51_ReconcileThings();
    triggered = false;
}
