if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 0)
    {
        with (o51_Game)
            scrSfx(soundOpen, 50);
        
        image_index = 1;
        saveState[0] = 1;
    }
    else if (saveState[0] == 1)
    {
        with (o51_Game)
            scrSfx(soundShowUp, 50);
        
        image_index = 0;
        saveState[0] = 2;
        instance_create(1296, 3120, o51_KarlaJay);
        
        with (o51_FilingCabinet2)
            saveState[0] = 8;
        
        with (o51_TrashCanKarla)
            saveState[0] = 1;
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
