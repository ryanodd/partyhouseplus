if (triggered && !verify(oTextBox))
{
    if (saveState[0] == 0)
    {
        saveState[0] = 1;
        
        with (o51_Player)
            instance_create(x, y + 16, o51_Lancelot);
        
        with (o51_Game)
            scr51_PlayBGM(areaID);
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
