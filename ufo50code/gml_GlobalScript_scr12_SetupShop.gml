function scr12_SetupShop(arg0)
{
    for (var i = 0; i < shopItemsMax; i++)
        shopItems[i] = "";
    
    if (arg0 == 11)
    {
        shopItems[0] = "BANDAGE";
        shopItems[1] = "a DERANGER";
        shopItems[2] = "g LITEVEST";
        shopItems[3] = "i WORN";
    }
    else if (arg0 == 21)
    {
        shopItems[0] = "BANDAGE";
        shopItems[1] = "ANTIDOTE";
        shopItems[2] = "LASSO";
        shopItems[3] = "e KITCHEN";
        shopItems[4] = "f BANDANA";
        shopItems[5] = "g WOOL";
        shopItems[6] = "h COTTON";
        shopItems[7] = "i LEATHER";
    }
    else if (arg0 == 26)
    {
        shopItems[0] = "a DERANGER";
        shopItems[1] = "b COACH";
    }
    else if (arg0 == 31)
    {
        shopItems[0] = "BANDAGE";
        shopItems[1] = "ANTIDOTE";
        shopItems[2] = "LASSO";
        shopItems[3] = "BEDROLLS";
        shopItems[4] = "f BOLO";
        shopItems[5] = "g LEATHER";
        shopItems[6] = "h WOOL";
        shopItems[7] = "i SNAKE";
    }
    else if (arg0 == 36)
    {
        shopItems[0] = "a PEPPRBOX";
        shopItems[1] = "b COACH";
        shopItems[2] = "c LONGRIFL";
    }
    else if (arg0 == 41)
    {
        shopItems[0] = "BANDAGE";
        shopItems[1] = "OINTMENT";
        shopItems[2] = "ANTIDOTE";
        shopItems[3] = "LASSO";
        shopItems[4] = "e DAGGER";
        shopItems[5] = "g PONCHO";
        shopItems[6] = "h LEATHER";
        shopItems[7] = "i EELSKIN";
    }
    else if (arg0 == 51)
    {
        shopItems[0] = "OINTMENT";
        shopItems[1] = "ANTIDOTE";
        shopItems[2] = "BEDROLLS";
        shopItems[3] = "HOLYWATER";
        shopItems[4] = "SALT";
        shopItems[5] = "LASSO";
        shopItems[6] = "d RATLING";
        shopItems[7] = "f CHARM";
    }
    else if (arg0 == 61)
    {
        shopItems[0] = "OINTMENT";
        shopItems[1] = "ANTIDOTE";
        shopItems[2] = "LASSO";
        shopItems[3] = "BEDROLLS";
        shopItems[4] = "a SIDEWIND";
        shopItems[5] = "b 4BARREL";
        shopItems[6] = "c INFANTRY";
        shopItems[7] = "d RATLING";
    }
    else if (arg0 == 81)
    {
        shopItems[0] = "OINTMENT";
        shopItems[1] = "MEDKIT";
        shopItems[2] = "ANTIDOTE";
        shopItems[3] = "BEDROLLS";
        shopItems[4] = "HOLYWATER";
        shopItems[5] = "SALT";
        shopItems[6] = "g DUSTER";
        shopItems[7] = "h SILK";
    }
    else if (arg0 == 86)
    {
        shopItems[0] = "a PEACEMKR";
        shopItems[1] = "b NOCKER";
        shopItems[2] = "c BUFFALO";
        shopItems[3] = "d MITRAIL";
    }
    else if (arg0 == 91)
    {
        shopItems[0] = "OINTMENT";
        shopItems[1] = "MEDKIT";
        shopItems[2] = "ANTIDOTE";
        shopItems[3] = "LASSO";
        shopItems[4] = "f BONE";
        shopItems[5] = "g DEMON";
    }
    else if (arg0 == 94)
    {
        shopItems[0] = "e OBSIDIAN";
        shopItems[1] = "e TOOTHPIK";
        shopItems[2] = "b PUNTER";
        shopItems[3] = "d INFERNO";
    }
    else if (arg0 == 138)
    {
        shopItems[0] = "DOGTREAT A";
        shopItems[1] = "DOGTREAT D";
        shopItems[2] = "DOGTREAT E";
    }
    
    for (var i = 0; i < shopItemsMax; i++)
    {
        if (arg0 == 138)
            shopPrices[i] = scr12_ItemGetVal(shopItems[i], 2);
        else
            shopPrices[i] = scr12_ItemGetVal(shopItems[i], 1);
    }
}
