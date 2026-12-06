if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 2)
    {
        destroyTimer = 120;
        
        with (o51_Game)
            scrSfx(soundDisappear, 50);
        
        saveState[0] = 3;
        
        with (o51_Player)
            saveState[2] = 2;
    }
    
    scr51_ReconcileThings();
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}

if (saveState[0] == 3 && destroyTimer == 0)
    instance_destroy();
