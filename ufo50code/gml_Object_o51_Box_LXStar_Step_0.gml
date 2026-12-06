if (saveState[0] >= 1)
    image_index = 1;

if (triggered && !instance_exists(oTextBox))
{
    scr51_ReconcileThings();
    
    with (o51_Game)
        waiting = false;
    
    triggered = false;
}
