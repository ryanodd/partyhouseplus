if (!instance_exists(o12__Game))
    exit;

if (instance_exists(oTextBox))
    exit;

if (!activate)
    exit;

if (flipped == 0)
{
    if (num == 1)
        o12__Game.storyLever1 = 1;
    else if (num == 2)
        o12__Game.storyLever2 = 1;
    else if (num == 3)
        o12__Game.storyLever3 = 1;
    else if (num == 4)
        o12__Game.storyLever4 = 1;
    else if (num == 5)
        o12__Game.storyLever5 = 1;
    else if (num == 6)
        o12__Game.storyLever6 = 1;
    
    if (o12__Game.storyLever1 == 1 && o12__Game.storyLever2 == 1 && o12__Game.storyLever3 == 1 && o12__Game.storyLever4 == 1 && o12__Game.storyLever5 == 1 && o12__Game.storyLever6 == 1)
    {
        with (o12__Game)
            scrSfx(soundOrbAll, 60);
        
        scrDrawTextBoxSplit(scrString("orb_01"));
    }
    else
    {
        with (o12__Game)
            scrSfx(soundOrbSingle, 60);
        
        scrDrawTextBoxSplit(scrString("orb_02"));
    }
    
    flipped = 1;
}
else
{
    scrDrawTextBoxSplit(scrString("orb_03"));
}

activate = false;
