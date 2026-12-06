if (!instance_exists(oTextBox))
{
    if (activate)
    {
        if (scr12_InvRemove("HORSESHOE"))
        {
            with (o12__Game)
                scrSfx(soundUnlock, 80);
            
            scrDrawTextBoxSplit(scrString("horseshoe_01"));
            instance_create(x, y, o12_mapWarpPortal);
            o12__Game.story = 17;
            instance_destroy();
        }
        else
        {
            scrDrawTextBoxSplit(scrString("horseshoe_02"));
            activate = false;
        }
    }
}
