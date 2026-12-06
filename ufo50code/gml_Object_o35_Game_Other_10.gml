switch (spellString)
{
    case "LRU":
    case "LRD":
    case "RLU":
    case "RLD":
    case "UDL":
    case "UDR":
    case "DUL":
    case "DUR":
        spellID = UnknownEnum.Value_0;
        spellName = scrString("spell_name_map");
        spellCost = 8;
        break;
    
    case "UUU":
    case "DDD":
        spellID = UnknownEnum.Value_1;
        spellName = scrString("spell_name_pierce");
        spellCost = 12;
        break;
    
    case "ULDDR":
    case "URDDL":
    case "DLUUR":
    case "DRUUL":
        spellID = UnknownEnum.Value_2;
        spellName = scrString("spell_name_shield");
        spellCost = 16;
        break;
    
    case "UULDLDRDR":
    case "DDLULURUR":
    case "UURDRDLDL":
    case "DDRURULUL":
        spellID = UnknownEnum.Value_3;
        spellName = scrString("spell_name_fireball");
        spellCost = 28;
        break;
    
    case "ULURRDD":
    case "URULLDD":
    case "DLDRRUU":
    case "DRDLLUU":
        spellID = UnknownEnum.Value_4;
        spellName = scrString("spell_name_whirlwind");
        spellCost = 24;
        break;
    
    case "ULLUURRDD":
    case "URRUULLDD":
    case "DLLDDRRUU":
    case "DRRDDLLUU":
    case "DDDLLUURR":
    case "DDDRRUULL":
    case "UUULLDDRR":
    case "UUURRDDLL":
        spellID = UnknownEnum.Value_5;
        spellName = scrString("spell_name_ice_block");
        spellCost = 16;
        break;
    
    case "ULDR":
    case "URDL":
    case "DLUR":
    case "DRUL":
    case "LDRU":
    case "RDLU":
    case "LURD":
    case "RULD":
        spellID = UnknownEnum.Value_6;
        spellName = scrString("spell_name_spark");
        spellCost = 8;
        break;
    
    case "LUUU":
    case "RUUU":
    case "LDDD":
    case "RDDD":
        spellID = UnknownEnum.Value_12;
        spellName = scrString("spell_name_gate");
        spellCost = 20;
        break;
    
    case "LURUU":
    case "RULUU":
    case "LDRDD":
    case "RDLDD":
        spellID = UnknownEnum.Value_14;
        spellName = scrString("spell_name_heal_minor");
        spellCost = 20;
        break;
    
    case "LLURRRUU":
    case "RRULLLUU":
    case "LLDRRRDD":
    case "RRDLLLDD":
        spellID = UnknownEnum.Value_15;
        spellName = scrString("spell_name_heal_major");
        spellCost = 32;
        break;
    
    case "RRURDDLD":
    case "LLULDDRD":
    case "RRDRUULU":
    case "LLDLUURU":
        spellID = UnknownEnum.Value_16;
        spellName = scrString("spell_name_fly");
        spellCost = 24;
        break;
    
    case "LRULLURR":
    case "LRURRULL":
    case "RLULLURR":
    case "RLURRULL":
        spellID = UnknownEnum.Value_13;
        spellName = scrString("spell_name_lightning_storm");
        spellCost = 40;
        break;
    
    case "LLRUDD":
    case "RRLUDD":
    case "LLRDUU":
    case "RRLDUU":
    case "LUDLRD":
    case "RUDRLD":
    case "LDULRU":
    case "RDURLU":
    case "LDUUDL":
    case "RDUUDR":
    case "LUDDUL":
    case "RUDDUR":
        spellID = UnknownEnum.Value_11;
        spellName = scrString("spell_name_haste");
        spellCost = 20;
        break;
    
    case "UUDRLL":
    case "DDURLL":
    case "UUDLRR":
    case "DDULRR":
    case "ULRRLU":
    case "DLRRLD":
    case "URLLRU":
    case "DRLLRD":
    case "ULRUDR":
    case "DLRDUR":
    case "URLUDL":
    case "DRLDUL":
        spellID = UnknownEnum.Value_7;
        spellName = scrString("spell_name_slow");
        spellCost = 24;
        break;
    
    case "DRDRDRUU":
    case "URURURDD":
    case "DLDLDLUU":
    case "ULULULDD":
        spellID = UnknownEnum.Value_9;
        spellName = scrString("spell_name_invisible");
        spellCost = 32;
        break;
    
    case "ULLDRDR":
    case "URRDLDL":
    case "DLLURUR":
    case "DRRULUL":
    case "ULDLDRR":
    case "URDRDLL":
    case "DLULURR":
    case "DRURULL":
        spellID = UnknownEnum.Value_8;
        spellName = scrString("spell_name_silence");
        spellCost = 24;
        break;
    
    case "UURRDLLLL":
    case "UULLDRRRR":
    case "URRULLDLL":
    case "ULLURRDRR":
    case "DDRRULLLL":
    case "DDLLURRRR":
    case "DRRDLLULL":
    case "DLLDRRURR":
        spellID = UnknownEnum.Value_10;
        spellName = scrString("spell_name_double");
        spellCost = 48;
        break;
    
    default:
        spellID = -1;
        spellName = scrString("spell_casting");
        spellCost = 0;
        break;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10,
    Value_11,
    Value_12,
    Value_13,
    Value_14,
    Value_15,
    Value_16
}
