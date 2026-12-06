if (instance_exists(oTextBox))
    exit;

if (activate)
{
    if (scr12_InvRemove("RUSTY KEY"))
    {
        with (o12__Game)
            scrSfx(soundUnlock, 80);
        
        scrDrawTextBoxSplit(scrString("door_01"));
        o12__Game.story = 11;
        instance_destroy();
    }
    else
    {
        scrDrawTextBoxSplit(scrString("door_02"));
    }
    
    activate = false;
}
