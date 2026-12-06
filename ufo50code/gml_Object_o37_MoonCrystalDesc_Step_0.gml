if (!instance_exists(oTextBox))
{
    if (activate)
    {
        if (o37_Game.currRun > 0)
            scrDrawTextBoxSplit(scrStringVal("youve_been_here_before", o37_Game.currRun));
        else
            scrDrawTextBoxSplit(scrString("moon_crystal_spins"));
        
        with (oTextBox)
        {
            if (verify(o37_Game))
                soundText = o37_Game.soundTextDefault;
            
            height = 48;
        }
        
        activate = false;
        state = 0;
        exit;
    }
}
