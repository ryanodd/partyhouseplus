var _k = 0;
var _spellstring = "";

switch (mySpellId)
{
    case UnknownEnum.Value_0:
        mySpellName = scrString("spell_name_map");
        _spellstring = "UDR";
        break;
    
    case UnknownEnum.Value_1:
        mySpellName = scrString("spell_name_pierce");
        _spellstring = "UUU";
        break;
    
    case UnknownEnum.Value_2:
        mySpellName = scrString("spell_name_shield");
        _spellstring = "ULDDR";
        break;
    
    case UnknownEnum.Value_3:
        mySpellName = scrString("spell_name_fireball");
        _spellstring = "UULDLDRDR";
        break;
    
    case UnknownEnum.Value_4:
        mySpellName = scrString("spell_name_whirlwind");
        _spellstring = "ULURRDD";
        break;
    
    case UnknownEnum.Value_5:
        mySpellName = scrString("spell_name_ice_block");
        _spellstring = "DLLDDRRUU";
        break;
    
    case UnknownEnum.Value_6:
        mySpellName = scrString("spell_name_spark");
        _spellstring = "URDL";
        break;
    
    case UnknownEnum.Value_7:
        mySpellName = scrString("spell_name_slow");
        _spellstring = "UUDRLL";
        break;
    
    case UnknownEnum.Value_8:
        mySpellName = scrString("spell_name_silence");
        _spellstring = "DLLURUR";
        break;
    
    case UnknownEnum.Value_9:
        mySpellName = scrString("spell_name_invisible");
        _spellstring = "DRDRDRUU";
        break;
    
    case UnknownEnum.Value_10:
        mySpellName = scrString("spell_name_double");
        _spellstring = "UURRDLLLL";
        break;
    
    case UnknownEnum.Value_11:
        mySpellName = scrString("spell_name_haste");
        _spellstring = "LLRUDD";
        break;
    
    case UnknownEnum.Value_12:
        mySpellName = scrString("spell_name_gate");
        _spellstring = "RDDD";
        break;
    
    case UnknownEnum.Value_13:
        mySpellName = scrString("spell_name_lightning_storm");
        _spellstring = "LRULLURR";
        break;
    
    case UnknownEnum.Value_14:
        mySpellName = scrString("spell_name_heal_minor");
        _spellstring = "LDRDD";
        break;
    
    case UnknownEnum.Value_15:
        mySpellName = scrString("spell_name_heal_major");
        _spellstring = "LLURRRUU";
        break;
    
    case UnknownEnum.Value_16:
        mySpellName = scrString("spell_name_fly");
        _spellstring = "RRURDDLD";
        break;
}

_k = 0;

for (var i = 1; i < (string_length(_spellstring) + 1); i++)
{
    switch (string_char_at(_spellstring, i))
    {
        case "U":
            inputInstruct[_k++] = 90;
            break;
        
        case "D":
            inputInstruct[_k++] = 270;
            break;
        
        case "L":
            inputInstruct[_k++] = 180;
            break;
        
        case "R":
            inputInstruct[_k++] = 0;
            break;
    }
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
