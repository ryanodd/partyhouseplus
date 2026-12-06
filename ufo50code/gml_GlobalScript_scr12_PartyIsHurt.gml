function scr12_PartyIsHurt(arg0, arg1)
{
    if (arg0 < floor(arg1 / 3) && arg0 < 100)
        return true;
    else
        return false;
}
