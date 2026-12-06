if (saveState[0] >= 2)
    image_index = 1;

if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 1)
    {
        with (o51_Game)
            scrSfx(soundOpen, 50);
        
        saveState[0] = 2;
        scr51_ReconcileThings();
    }
    
    with (o51_Game)
        waiting = false;
}
