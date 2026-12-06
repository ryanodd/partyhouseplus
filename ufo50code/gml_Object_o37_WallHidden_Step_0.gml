if (!verify(o37_Game))
    exit;

if (!instance_exists(oTextBox))
{
    if (activate)
    {
        scrDrawTextBoxSplit(scrStringManual("game_meta_message_37", 0));
        
        with (oTextBox)
        {
            soundText = o37_Game.soundTextDefault;
            height = 48;
        }
        
        activate = false;
    }
}
