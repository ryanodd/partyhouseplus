if (!instance_exists(oTextBox))
    dir = fixedDir;

if (triggered && !instance_exists(oTextBox))
{
    if (verify(o51_Player) && o51_Player.saveState[2] == 3)
    {
        o51_Player.saveState[2] = 4;
        instance_create(3296, 2400, o51_IanSpinzer);
        
        with (o51_Game)
            scrSfx(soundShowUp, 50);
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
