if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 0)
    {
        with (o51_Game)
            scrSfx(soundTearDownCartoon, 50);
    }
    
    saveState[0] = 1;
    scr51_ReconcileThings();
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
