with (o51_Box_Smolski)
{
    if (saveState[1] >= 3)
        other.image_index = 1;
}

if (triggered && !verify(oTextBox))
{
    with (o51_Box_Smolski)
    {
        if (saveState[1] == 4)
        {
            other.destroyTimer = 120;
            
            with (o51_Game)
                scrSfx(soundDisappear, 50);
        }
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
