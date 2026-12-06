if (saveState[0] >= 3)
    image_index = 1;

if (triggered && !verify(oTextBox))
{
    if (saveState[0] <= 1)
    {
        saveState[0]++;
    }
    else if (saveState[0] == 2)
    {
        saveState[0] = 3;
        
        with (o51_Player)
        {
            instance_create(992, 3488, o51_GerrySmolski);
            instance_create(1024, 3520, o51_BobySmolski);
        }
        
        with (o51_Game)
            scrSfx(soundShowUp, 50);
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
