if (triggered && !instance_exists(oTextBox))
{
    scr51_ReconcileThings();
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
