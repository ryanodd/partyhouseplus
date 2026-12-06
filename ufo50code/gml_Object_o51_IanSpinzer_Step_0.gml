if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 0 && y > 2000)
    {
        destroyTimer = 120;
        
        with (o51_Game)
            scrSfx(soundDisappear, 50);
        
        scr51_ReconcileThings();
    }
    else if (saveState[0] == 3)
    {
        destroyTimer = 120;
        
        with (o51_Game)
            scrSfx(soundDisappear, 50);
        
        with (o51_LX3_Milk)
            saveState[1] = 3;
        
        scr51_ReconcileThings();
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
