if (!activate)
    exit;

if (replace_string)
{
    switch (new_string_index)
    {
        case 10:
            str = scrStringVal("grave_cowboy", o12__Game.party[partyCheckFor].name);
            break;
        
        case 11:
            str = scrStringManual("game_meta_message_12_grave", 0);
            break;
    }
}

scrDrawTextBoxSplit(str);
activate = false;
