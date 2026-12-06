if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 1)
    {
        with (o51_Player)
            saveState[2] = 1;
        
        with (o51_Game)
            inventoryBlink[2] = 120;
        
        with (o51_Game)
            scrSfx(soundItemPickup, 50);
        
        with (o51_JoyAkebi)
            saveState[0] = 2;
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}

if (verify(o51_Player) && o51_Player.saveState[2] >= 1)
    instance_destroy();
