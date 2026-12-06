if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 1)
    {
        saveState[0] = 2;
        
        with (o51_Player)
            saveState[1] = 3;
        
        with (o51_Game)
            inventoryBlink[1] = 120;
        
        with (o51_Game)
            scrSfx(soundItemPickup, 50);
        
        scr51_ReconcileThings();
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
