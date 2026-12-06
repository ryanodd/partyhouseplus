if (saveState[0] >= 1)
    image_index = 1;

if (triggered && !instance_exists(oTextBox) && verify(o51_Player))
{
    if (saveState[0] == 0 && o51_Player.saveState[1] == 1)
    {
        saveState[0] = 1;
    }
    else if (saveState[0] == 1 && !instance_exists(o51_LX2Broken))
    {
        with (o51_Game)
            scrSfx(soundPlaceItem, 50);
        
        saveState[0] = 2;
        scr51_ReconcileThings();
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
