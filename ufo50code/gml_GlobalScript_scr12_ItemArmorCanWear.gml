function scr12_ItemArmorCanWear(arg0, arg1)
{
    if (arg0 == PTYPE_COWBOY)
    {
        if (arg1 == "g LITEVEST")
            return true;
        else if (arg1 == "g WOOL")
            return true;
        else if (arg1 == "g LEATHER")
            return true;
        else if (arg1 == "g PONCHO")
            return true;
        else if (arg1 == "g DUSTER")
            return true;
        else if (arg1 == "g DEMON")
            return true;
        else if (arg1 == "h COTTON")
            return true;
        else if (arg1 == "h WOOL")
            return true;
        else if (arg1 == "h LEATHER")
            return true;
        else if (arg1 == "h SILK")
            return true;
        else if (arg1 == "h ROYAL")
            return true;
    }
    else if (arg0 == PTYPE_SHAMAN)
    {
        if (arg1 == "g LITEVEST")
            return true;
        else if (arg1 == "g WOOL")
            return true;
        else if (arg1 == "g LEATHER")
            return true;
        else if (arg1 == "h COTTON")
            return true;
        else if (arg1 == "h WOOL")
            return true;
        else if (arg1 == "h LEATHER")
            return true;
        else if (arg1 == "h SILK")
            return true;
        else if (arg1 == "h ROYAL")
            return true;
    }
    else if (arg0 == PTYPE_DOCTOR)
    {
        if (arg1 == "g LITEVEST")
            return true;
        else if (arg1 == "g WOOL")
            return true;
        else if (arg1 == "g LEATHER")
            return true;
        else if (arg1 == "g PONCHO")
            return true;
        else if (arg1 == "h COTTON")
            return true;
        else if (arg1 == "h WOOL")
            return true;
        else if (arg1 == "h LEATHER")
            return true;
        else if (arg1 == "h SILK")
            return true;
        else if (arg1 == "h ROYAL")
            return true;
    }
    else if (arg0 == PTYPE_MONK)
    {
        if (arg1 == "g LITEVEST")
            return true;
        else if (arg1 == "g WOOL")
            return true;
        else if (arg1 == "g LEATHER")
            return true;
        else if (arg1 == "g PONCHO")
            return true;
        else if (arg1 == "g DUSTER")
            return true;
        else if (arg1 == "h COTTON")
            return true;
        else if (arg1 == "h WOOL")
            return true;
        else if (arg1 == "h LEATHER")
            return true;
        else if (arg1 == "h SILK")
            return true;
        else if (arg1 == "h ROYAL")
            return true;
    }
    else if (arg0 == PTYPE_SNIPER)
    {
        if (arg1 == "g LITEVEST")
            return true;
        else if (arg1 == "g WOOL")
            return true;
        else if (arg1 == "g LEATHER")
            return true;
        else if (arg1 == "g PONCHO")
            return true;
        else if (arg1 == "g DUSTER")
            return true;
        else if (arg1 == "h COTTON")
            return true;
        else if (arg1 == "h WOOL")
            return true;
        else if (arg1 == "h LEATHER")
            return true;
        else if (arg1 == "h SILK")
            return true;
        else if (arg1 == "h ROYAL")
            return true;
    }
    else if (arg0 == PTYPE_BANKER)
    {
        if (arg1 == "g LITEVEST")
            return true;
        else if (arg1 == "g WOOL")
            return true;
        else if (arg1 == "g LEATHER")
            return true;
        else if (arg1 == "h COTTON")
            return true;
        else if (arg1 == "h WOOL")
            return true;
        else if (arg1 == "h LEATHER")
            return true;
        else if (arg1 == "h SILK")
            return true;
        else if (arg1 == "h ROYAL")
            return true;
    }
    else if (arg0 == PTYPE_DANCER)
    {
        if (arg1 == "h COTTON")
            return true;
        else if (arg1 == "h WOOL")
            return true;
        else if (arg1 == "h LEATHER")
            return true;
        else if (arg1 == "h SILK")
            return true;
        else if (arg1 == "h ROYAL")
            return true;
    }
    else if (arg0 == PTYPE_DOG)
    {
        return false;
    }
    
    return false;
}
