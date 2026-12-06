if (saveState[0] >= 1)
    image_index = 1;

if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 0)
    {
        saveState[0] = 1;
        
        with (o51_Player)
            saveState[0] = 1;
        
        with (o51_Game)
            inventoryBlink[0] = 120;
        
        with (o51_Game)
            scrSfx(soundItemPickup, 50);
    }
    
    with (o51_Game)
        waiting = false;
    
    triggered = false;
}
