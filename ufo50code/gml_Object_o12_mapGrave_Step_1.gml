if (x == 2080 && y == 1312)
{
    partyCheckFor = scr12_PartyCheckFor(o12__Game.PTYPE_COWBOY);
    
    if (scr12_PartyCheckForAlive(partyCheckFor))
    {
        replace_string = true;
        new_string_index = 10;
    }
}
else if (x == 256 && y == 1056)
{
    replace_string = true;
    new_string_index = 11;
}
