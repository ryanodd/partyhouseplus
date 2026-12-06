function scr12_ItemCheckType()
{
    var _item = argument[0];
    var _char = string_char_at(_item, 1);
    var _setValues = true;
    
    if (argument_count > 1)
        _setValues = argument[1];
    
    if (_setValues)
    {
        isWeapon = false;
        isNecklace = false;
        isArmor = false;
        isShoes = false;
        tempStat = scr12_ItemGetVal(_item, 0);
    }
    
    if (_item == "")
        return "NONE";
    
    if (_char == "a")
    {
        if (_setValues)
            isWeapon = true;
        
        return "PISTOL";
    }
    
    if (_char == "b")
    {
        if (_setValues)
            isWeapon = true;
        
        return "SHOTGUN";
    }
    
    if (_char == "c")
    {
        if (_setValues)
            isWeapon = true;
        
        return "RIFLE";
    }
    
    if (_char == "d")
    {
        if (_setValues)
            isWeapon = true;
        
        return "HEAVY";
    }
    
    if (_char == "e")
    {
        if (_setValues)
            isWeapon = true;
        
        return "KNIFE";
    }
    
    if (_char == "j")
    {
        if (_setValues)
            isWeapon = true;
        
        return "BOW";
    }
    
    if (_char == "f")
    {
        if (_setValues)
            isNecklace = true;
        
        return "NECKLACE";
    }
    
    if (_char == "g" || _char == "h")
    {
        if (_setValues)
            isArmor = true;
        
        return "ARMOR";
    }
    
    if (_char == "i")
    {
        if (_setValues)
            isShoes = true;
        
        return "SHOES";
    }
    
    if (_item == "BANDAGE" || _item == "BANDHALF" || _item == "HERB" || _item == "HERBHALF" || _item == "OINTMENT" || _item == "OINTHALF" || _item == "MEDKIT" || _item == "MEDHALF" || _item == "HOLYWATER" || _item == "ROOTBEER" || _item == "COFFEE" || _item == "MINTLEAF" || _item == "P.PEAR" || _item == "ANTIDOTE" || _item == "ANTIHALF")
        return "ITEM_HEAL";
    
    if (_item == "DOGTREAT A" || _item == "DOGTREAT D" || _item == "DOGTREAT E" || _item == "k MINE" || _item == "k FOCUS")
        return "ITEM_UPGRADE";
    
    if (_item == "BEDROLLS")
        return "ITEM_SLEEP";
    
    if (_item == "LASSO")
        return "ITEM_ATTACK";
    
    if (_item == "TOOLBOX" || _item == "LETTER" || _item == "M. MIRROR" || _item == "RUSTY KEY" || _item == "DETONATOR" || _item == "DEVIL HORN" || _item == "HORSESHOE" || _item == "HAMMER" || _item == "SCALE")
        return "ITEM_PLOT";
    
    return "ITEM_MISC";
}
