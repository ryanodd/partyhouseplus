if (!instance_exists(oTextBox))
{
    if (activate)
    {
        if (scr12_InvRemove("DETONATOR"))
        {
            with (o12__Game)
                scrSfx(soundExplosion, 80);
            
            scrDrawTextBoxSplit(scrString("dynamite_01"));
            activate = false;
            instance_create(x + 32, y + 32, o12_ExplosionGen);
            
            with (o12_mapRock)
                instance_destroy();
            
            o12__Game.story = 13;
            instance_destroy();
        }
        else
        {
            scrDrawTextBoxSplit(scrString("dynamite_02"));
            activate = false;
        }
    }
}
