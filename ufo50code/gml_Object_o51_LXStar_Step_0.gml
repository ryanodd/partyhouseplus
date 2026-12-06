if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 0)
    {
        saveState[0] = 1;
    }
    else if (saveState[0] == 1)
    {
        saveState[0] = 2;
    }
    else if (saveState[0] == 2)
    {
        saveState[0] = 3;
        
        with (o51_Box_LXStar)
            saveState[1] = 1;
        
        destroyTimer = 120;
        
        with (o51_Game)
            scrSfx(soundDisappear, 50);
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
