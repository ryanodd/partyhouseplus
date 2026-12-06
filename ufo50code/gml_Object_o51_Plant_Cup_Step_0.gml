if (triggered && !instance_exists(oTextBox))
{
    if (saveState[0] == 0)
    {
        saveState[0] = 1;
        instance_create(x - 16, y + 16, o51_PlasticCup);
    }
    
    triggered = false;
    
    with (o51_Game)
        waiting = false;
}
