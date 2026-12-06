function scr12_InvSort()
{
    for (var i = 0; i < 100; i++)
    {
        itemTemp[i] = 0;
        itemNameTemp[i] = "";
    }
    
    var n = 0;
    itemNameTemp[n] = "BANDHALF";
    n += 1;
    itemNameTemp[n] = "BANDAGE";
    n += 1;
    itemNameTemp[n] = "HERBHALF";
    n += 1;
    itemNameTemp[n] = "HERB";
    n += 1;
    itemNameTemp[n] = "OINTHALF";
    n += 1;
    itemNameTemp[n] = "OINTMENT";
    n += 1;
    itemNameTemp[n] = "MEDHALF";
    n += 1;
    itemNameTemp[n] = "MEDKIT";
    n += 1;
    itemNameTemp[n] = "ANTIHALF";
    n += 1;
    itemNameTemp[n] = "ANTIDOTE";
    n += 1;
    itemNameTemp[n] = "HOLYWATER";
    n += 1;
    itemNameTemp[n] = "ROOTBEER";
    n += 1;
    itemNameTemp[n] = "COFFEE";
    n += 1;
    itemNameTemp[n] = "MINTLEAF";
    n += 1;
    itemNameTemp[n] = "P.PEAR";
    n += 1;
    itemNameTemp[n] = "LASSO";
    n += 1;
    itemNameTemp[n] = "BEDROLLS";
    n += 1;
    itemNameTemp[n] = "FEATHER";
    n += 1;
    itemNameTemp[n] = "SALT";
    n += 1;
    itemNameTemp[n] = "DOGTREAT A";
    n += 1;
    itemNameTemp[n] = "DOGTREAT D";
    n += 1;
    itemNameTemp[n] = "DOGTREAT E";
    n += 1;
    itemNameTemp[n] = "k MINE";
    n += 1;
    itemNameTemp[n] = "k FOCUS";
    n += 1;
    itemNameTemp[n] = "a DERANGER";
    n += 1;
    itemNameTemp[n] = "a PEPPRBOX";
    n += 1;
    itemNameTemp[n] = "a SIDEWIND";
    n += 1;
    itemNameTemp[n] = "a DRAGOON";
    n += 1;
    itemNameTemp[n] = "a PEACEMKR";
    n += 1;
    itemNameTemp[n] = "a HELLFANG";
    n += 1;
    itemNameTemp[n] = "b COACH";
    n += 1;
    itemNameTemp[n] = "b 4BARREL";
    n += 1;
    itemNameTemp[n] = "b BUSTER";
    n += 1;
    itemNameTemp[n] = "b NOCKER";
    n += 1;
    itemNameTemp[n] = "b PUNTER";
    n += 1;
    itemNameTemp[n] = "c LONGRIFL";
    n += 1;
    itemNameTemp[n] = "c SCORPION";
    n += 1;
    itemNameTemp[n] = "c INFANTRY";
    n += 1;
    itemNameTemp[n] = "c BUFFALO";
    n += 1;
    itemNameTemp[n] = "c MUSKET";
    n += 1;
    itemNameTemp[n] = "c CALAMITY";
    n += 1;
    itemNameTemp[n] = "d RATLING";
    n += 1;
    itemNameTemp[n] = "d MITRAIL";
    n += 1;
    itemNameTemp[n] = "d BLITZER";
    n += 1;
    itemNameTemp[n] = "d INFERNO";
    n += 1;
    itemNameTemp[n] = "e KITCHEN";
    n += 1;
    itemNameTemp[n] = "e DAGGER";
    n += 1;
    itemNameTemp[n] = "e BOWIE";
    n += 1;
    itemNameTemp[n] = "e OBSIDIAN";
    n += 1;
    itemNameTemp[n] = "e TOOTHPIK";
    n += 1;
    itemNameTemp[n] = "j WOOD";
    n += 1;
    itemNameTemp[n] = "j RECURVE";
    n += 1;
    itemNameTemp[n] = "j EAGLE";
    n += 1;
    itemNameTemp[n] = "f BANDANA";
    n += 1;
    itemNameTemp[n] = "f BOLO";
    n += 1;
    itemNameTemp[n] = "f CHARM";
    n += 1;
    itemNameTemp[n] = "f BONE";
    n += 1;
    itemNameTemp[n] = "f DIAMOND";
    n += 1;
    itemNameTemp[n] = "f RESIST";
    n += 1;
    itemNameTemp[n] = "f SHAMAN";
    n += 1;
    itemNameTemp[n] = "f FOCUS";
    n += 1;
    itemNameTemp[n] = "g LITEVEST";
    n += 1;
    itemNameTemp[n] = "g WOOL";
    n += 1;
    itemNameTemp[n] = "g LEATHER";
    n += 1;
    itemNameTemp[n] = "g PONCHO";
    n += 1;
    itemNameTemp[n] = "g DUSTER";
    n += 1;
    itemNameTemp[n] = "g DEMON";
    n += 1;
    itemNameTemp[n] = "h COTTON";
    n += 1;
    itemNameTemp[n] = "h WOOL";
    n += 1;
    itemNameTemp[n] = "h LEATHER";
    n += 1;
    itemNameTemp[n] = "h SILK";
    n += 1;
    itemNameTemp[n] = "h ROYAL";
    n += 1;
    itemNameTemp[n] = "i WORN";
    n += 1;
    itemNameTemp[n] = "i LEATHER";
    n += 1;
    itemNameTemp[n] = "i SNAKE";
    n += 1;
    itemNameTemp[n] = "i EELSKIN";
    n += 1;
    itemNameTemp[n] = "i GATOR";
    n += 1;
    itemNameTemp[n] = "i MOCASIN";
    n += 1;
    itemNameTemp[n] = "ABYSSIDIAN";
    n += 1;
    itemNameTemp[n] = "DIAMOND";
    n += 1;
    itemNameTemp[n] = "RUBY";
    n += 1;
    itemNameTemp[n] = "EMERALD";
    n += 1;
    itemNameTemp[n] = "TOPAZ";
    n += 1;
    itemNameTemp[n] = "GOLD";
    n += 1;
    itemNameTemp[n] = "SILVER";
    n += 1;
    itemNameTemp[n] = "IRON ORE";
    n += 1;
    itemNameTemp[n] = "TOOLBOX";
    n += 1;
    itemNameTemp[n] = "LETTER";
    n += 1;
    itemNameTemp[n] = "M. MIRROR";
    n += 1;
    itemNameTemp[n] = "RUSTY KEY";
    n += 1;
    itemNameTemp[n] = "DETONATOR";
    n += 1;
    itemNameTemp[n] = "DEVIL HORN";
    n += 1;
    itemNameTemp[n] = "HORSESHOE";
    n += 1;
    itemNameTemp[n] = "HAMMER";
    n += 1;
    itemNameTemp[n] = "SCALE";
    n += 1;
    
    for (var i = 0; i < (invMax + 1); i++)
    {
        for (var j = 0; j < 100; j++)
        {
            if (inv[i] == itemNameTemp[j])
                itemTemp[j] += 1;
        }
        
        inv[i] = "";
    }
    
    n = 0;
    
    for (var i = 0; i < 100; i++)
    {
        if (itemTemp[i] > 0)
        {
            for (var j = 0; j < itemTemp[i]; j++)
            {
                inv[n] = itemNameTemp[i];
                n += 1;
            }
        }
    }
}
