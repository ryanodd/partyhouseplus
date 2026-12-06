if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 4)
    {
        saveState[0] = 5;
        scr51_ReconcileThings();
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
