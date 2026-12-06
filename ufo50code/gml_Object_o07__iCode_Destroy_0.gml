if (collected)
{
    if (type == 0)
    {
        instance_create(1568, 176, o07_SaveShell);
        instance_create(1584, 176, o07_SaveStation);
        o07__Game.bossActive = false;
    }
    else if (type == 1)
    {
        instance_create(1440, 992, o07_SaveShell);
        instance_create(1456, 992, o07_SaveStation);
        o07__Game.bossActive = false;
    }
    else if (type == 2)
    {
        instance_create(1664, 1824, o07_SaveShell);
        instance_create(1680, 1824, o07_SaveStation);
        o07__Game.bossActive = false;
    }
    else if (type == 3)
    {
        instance_create(3344, 1936, o07_SaveShell);
        instance_create(3360, 1936, o07_SaveStation);
        o07__Game.bossActive = false;
    }
    
    o07__Game.saveAtStation = true;
    
    with (o07__Game)
        scrSaveGame(0);
}
