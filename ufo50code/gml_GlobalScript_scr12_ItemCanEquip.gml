function scr12_ItemCanEquip(arg0, arg1)
{
    var can_equip = false;
    
    switch (string_char_at(arg1, 1))
    {
        case "a":
            isWeapon = true;
            can_equip = arg0.perkPISTOL > 0;
            break;
        
        case "b":
            isWeapon = true;
            can_equip = arg0.perkSHOTGUN > 0;
            break;
        
        case "c":
            isWeapon = true;
            can_equip = arg0.perkRIFLE > 0;
            break;
        
        case "d":
            isWeapon = true;
            can_equip = arg0.perkHEAVY > 0;
            break;
        
        case "e":
            isWeapon = true;
            can_equip = arg0.perkDOG == 0;
            break;
        
        case "j":
            isWeapon = true;
            can_equip = arg0.perkDOG == 0 && arg0.perkONEARM == 0;
            break;
        
        case "f":
            isNecklace = true;
            can_equip = true;
            break;
        
        case "g":
        case "h":
            isArmor = true;
            var _playerTypeTemp = arg0.type;
            
            if (_playerTypeTemp > 8)
                _playerTypeTemp = arg0.origType;
            
            can_equip = scr12_ItemArmorCanWear(_playerTypeTemp, arg1);
            break;
        
        case "i":
            isShoes = true;
            can_equip = arg0.perkDOG == 0;
            break;
    }
    
    return can_equip;
}
