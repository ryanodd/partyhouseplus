image_index = saveState[0];

if (triggered && !instance_exists(oTextBox))
{
    saveState[0] = !saveState[0];
    
    if (saveState[0])
    {
        with (o51_Game)
            scrSfx(soundOpen, 50);
    }
    else
    {
        with (o51_Game)
            scrSfx(soundClose, 50);
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
