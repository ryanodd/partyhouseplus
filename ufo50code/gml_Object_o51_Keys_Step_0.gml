if (triggered && !instance_exists(oTextBox))
{
    with (o51_Player)
        saveState[1] = 1;
    
    with (o51_Game)
        inventoryBlink[1] = 120;
    
    with (o51_Game)
        scrSfx(soundItemPickup, 50);
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
    
    instance_destroy();
}
