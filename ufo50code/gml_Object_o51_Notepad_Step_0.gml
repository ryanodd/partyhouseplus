if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 2)
    {
        saveState[0] = 0;
        
        with (o51_Player)
            saveState[2] = 6;
        
        with (o51_Game)
            inventoryBlink[2] = 120;
        
        with (o51_Game)
            scrSfx(soundItemPickup, 50);
        
        with (o51_IanSpinzer)
            saveState[0] = 3;
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
