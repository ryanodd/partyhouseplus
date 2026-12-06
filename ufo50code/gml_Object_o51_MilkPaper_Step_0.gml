if (triggered && !instance_exists(oTextBox))
{
    saveState[0] = 1;
    destroyTimer = 120;
    scr51_ReconcileThings();
    
    with (o51_Game)
        scrSfx(soundDisappear, 50);
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
