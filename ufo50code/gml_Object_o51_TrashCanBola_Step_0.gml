if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 0)
    {
        saveState[0] = 1;
    }
    else if (saveState[0] == 1)
    {
        saveState[0] = 2;
        
        with (o51_Game)
            inventoryBlink[2] = 120;
        
        with (o51_Game)
            scrSfx(soundItemPickup, 50);
        
        with (o51_Player)
            saveState[2] = 8;
        
        with (o51_LX3_Milk)
            saveState[1] = 4;
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
