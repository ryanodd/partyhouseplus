if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 0)
    {
        with (o51_Game)
            scrSfx(soundShowUp, 50);
        
        saveState[0] = 1;
        instance_create(1312, 2144, o51_DrainBug);
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}

if (saveState[0] >= 1)
    image_index = 1;
