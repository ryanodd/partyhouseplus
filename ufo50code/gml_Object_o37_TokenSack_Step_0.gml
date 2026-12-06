if (!verify(o37_Game))
    exit;

if (!instance_exists(oTextBox))
{
    if (activate)
    {
        if (o37_Game.tokens == 1)
            scrDrawTextBoxSplit(scrStringVal("token_sack_sing", o37_Game.tokens));
        else
            scrDrawTextBoxSplit(scrStringVal("token_sack", o37_Game.tokens));
        
        with (oTextBox)
        {
            soundText = o37_Game.soundTextDefault;
            height = 48;
        }
        
        activate = false;
    }
}
