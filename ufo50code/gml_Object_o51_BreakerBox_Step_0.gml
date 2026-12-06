if (saveState[0] >= 1)
    image_index = 1;

if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 0)
    {
        with (o51_Game)
            scrSfx(soundOpen, 50);
        
        saveState[0] = 1;
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
