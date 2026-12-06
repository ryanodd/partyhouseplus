if (saveState[0] == 1)
    image_index = 1;
else
    image_index = 0;

if (triggered && !instance_exists(oTextBox) && verify(o51_Player))
{
    if (saveState[0] == 0 && o51_Player.saveState[1] == 4)
    {
        saveState[0] = 1;
    }
    else if (saveState[0] == 1 && o51_Player.saveState[1] == 4)
    {
        o51_Player.saveState[1] = 5;
        
        with (o51_Game)
            inventoryBlink[1] = 120;
        
        with (o51_Game)
            scrSfx(soundItemPickup, 50);
        
        with (o51_LX2)
            saveState[0] = 1;
    }
    else if (saveState[0] == 1)
    {
        with (o51_Game)
            scrSfx(soundClose, 50);
        
        saveState[0] = 2;
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
