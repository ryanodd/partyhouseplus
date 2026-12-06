function scr12_PartyCheckForDead(arg0)
{
    trace("PARTYCHECKFORDEAD:", arg0);
    
    if (arg0 != -99 && arg0 >= -4 && arg0 < 0)
        return true;
    else
        return false;
}
