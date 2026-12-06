if (!instance_exists(oTextBox))
{
    if (activate)
    {
        scrDrawTextBoxSplit(scrString("useful_weapon"));
        
        with (oTextBox)
        {
            if (verify(o37_Game))
                soundText = o37_Game.soundTextDefault;
            
            height = 48;
        }
        
        activate = false;
    }
}
