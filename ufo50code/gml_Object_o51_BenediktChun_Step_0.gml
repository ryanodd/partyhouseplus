if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 3)
    {
        destroyTimer = 120;
        
        with (o51_Game)
            scrSfx(soundDisappear, 50);
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
