function scr33_InitUnitClasses()
{
    with (o33_UnitClass)
        instance_destroy();
    
    var unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_1;
        unit.name = scrStringExt("unit_name_1", "*", 8, 0);
        unit.cost = 3;
        unit.size = UnknownEnum.Value_32;
        unit.sprite_index = s33_Knight;
        unit.iconSprite = s33_KnightIcon;
        unit.hpMax = 5;
        unit.meleeDamage = 1;
        unit.rangeDamage = 0;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_1;
        unit.projCost = 0;
        unit.meleePow = 18;
        unitList[UnknownEnum.Value_1] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_2;
        unit.name = scrStringExt("unit_name_2", "*", 8, 0);
        unit.cost = 4;
        unit.size = UnknownEnum.Value_32;
        unit.sprite_index = s33_Elf;
        unit.iconSprite = s33_ElfIcon;
        unit.projSprite = s33_Arrow;
        unit.hpMax = 4;
        unit.meleeDamage = 1;
        unit.rangeDamage = 3;
        unit.meleePow = 12;
        unit.rangePow = 21;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_2;
        unit.projType = UnknownEnum.Value_1;
        unit.projCost = 1;
        unitList[UnknownEnum.Value_2] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_3;
        unit.name = scrStringExt("unit_name_3", "*", 8, 0);
        unit.cost = 5;
        unit.size = UnknownEnum.Value_64;
        unit.sprite_index = s33_Ogre;
        unit.iconSprite = s33_OgreIcon;
        unit.hpMax = 8;
        unit.meleeDamage = 3;
        unit.rangeDamage = 0;
        unit.meleePow = 12;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.mass = 2;
        unit.stunner = true;
        unitList[UnknownEnum.Value_3] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_4;
        unit.name = scrStringExt("unit_name_4", "*", 8, 0);
        unit.cost = 4;
        unit.size = UnknownEnum.Value_16;
        unit.sprite_index = s33_Rat;
        unit.iconSprite = s33_RatIcon;
        unit.hpMax = 3;
        unit.meleeDamage = 1;
        unit.rangeDamage = 0;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_1;
        unit.shotSequence[2] = UnknownEnum.Value_1;
        unit.sandSafe = false;
        unit.meleePow = 18;
        unitList[UnknownEnum.Value_4] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_5;
        unit.name = scrStringExt("unit_name_5", "*", 8, 0);
        unit.cost = 5;
        unit.SIZE = UnknownEnum.Value_32;
        unit.sprite_index = s33_Fishman;
        unit.iconSprite = s33_FishmanIcon;
        unit.projSprite = s33_Trident;
        unit.hpMax = 5;
        unit.meleeDamage = 2;
        unit.rangeDamage = 2;
        unit.meleePow = 18;
        unit.rangePow = 15;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_2;
        unit.projType = UnknownEnum.Value_5;
        unit.projCost = 1;
        unit.waterSafe = true;
        unitList[UnknownEnum.Value_5] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_6;
        unit.name = scrStringExt("unit_name_6", "*", 8, 0);
        unit.cost = 4;
        unit.size = UnknownEnum.Value_16;
        unit.sprite_index = s33_Spider;
        unit.iconSprite = s33_SpiderIcon;
        unit.hpMax = 3;
        unit.meleeDamage = 0;
        unit.rangeDamage = 0;
        unit.meleePow = 18;
        unit.poisonous = true;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_1;
        unitList[UnknownEnum.Value_6] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_7;
        unit.name = scrStringExt("unit_name_7", "*", 8, 0);
        unit.cost = 5;
        unit.size = UnknownEnum.Value_32;
        unit.sprite_index = s33_Cleric;
        unit.iconSprite = s33_ClericIcon;
        unit.projSprite = s33_Heal;
        unit.hpMax = 4;
        unit.meleeDamage = 1;
        unit.rangeDamage = -2;
        unit.meleePow = 9;
        unit.rangePow = 21;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_1;
        unit.shotSequence[2] = UnknownEnum.Value_2;
        unit.projType = UnknownEnum.Value_2;
        unit.projCost = 1;
        unitList[UnknownEnum.Value_7] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_8;
        unit.name = scrStringExt("unit_name_8", "*", 8, 0);
        unit.cost = 4;
        unit.size = UnknownEnum.Value_32;
        unit.sprite_index = s33_Bard;
        unit.iconSprite = s33_BardIcon;
        unit.projSprite = s33_Music;
        unit.hpMax = 6;
        unit.meleeDamage = 1;
        unit.rangeDamage = 0;
        unit.meleePow = 18;
        unit.rangePow = 21;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_2;
        unit.projType = UnknownEnum.Value_4;
        unit.projCost = 1;
        unitList[UnknownEnum.Value_8] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_9;
        unit.name = scrStringExt("unit_name_9", "*", 8, 0);
        unit.cost = 7;
        unit.size = UnknownEnum.Value_32;
        unit.sprite_index = s33_Vampire;
        unit.iconSprite = s33_VampireIcon;
        unit.hpMax = 6;
        unit.meleeDamage = 2;
        unit.meleePow = 15;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_1;
        unit.lifeDrain = true;
        unitList[UnknownEnum.Value_9] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_10;
        unit.name = scrStringExt("unit_name_10", "*", 8, 0);
        unit.cost = 6;
        unit.size = UnknownEnum.Value_32;
        unit.sprite_index = s33_Golem;
        unit.iconSprite = s33_GolemIcon;
        unit.hpMax = 8;
        unit.meleeDamage = 2;
        unit.meleePow = 12;
        unit.immobile = true;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_1;
        unitList[UnknownEnum.Value_10] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_11;
        unit.name = scrStringExt("unit_name_11", "*", 8, 0);
        unit.cost = 5;
        unit.size = UnknownEnum.Value_32;
        unit.sprite_index = s33_Mage;
        unit.iconSprite = s33_MageIcon;
        unit.projSprite = s33_AttackSpell;
        unit.hpMax = 5;
        unit.meleeDamage = 1;
        unit.meleePow = 18;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_1;
        unit.shotSequence[2] = UnknownEnum.Value_2;
        unit.rangeDamage = 1;
        unit.rangePow = 21;
        unit.projType = UnknownEnum.Value_8;
        unit.hazType = UnknownEnum.Value_0;
        unit.projCost = 1;
        unitList[UnknownEnum.Value_11] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_12;
        unit.name = scrStringExt("unit_name_12", "*", 8, 0);
        unit.cost = 3;
        unit.size = UnknownEnum.Value_32;
        unit.sprite_index = s33_Miner;
        unit.iconSprite = s33_MinerIcon;
        unit.hpMax = 4;
        unit.meleeDamage = 1;
        unit.rangeDamage = 0;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_1;
        unit.projCost = 0;
        unit.meleePow = 15;
        unit.mining = 3;
        unitList[UnknownEnum.Value_12] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_13;
        unit.name = scrStringExt("unit_name_13", "*", 8, 0);
        unit.cost = 3;
        unit.size = UnknownEnum.Value_16;
        unit.sprite_index = s33_Slime;
        unit.iconSprite = s33_SlimeIcon;
        unit.hpMax = 3;
        unit.meleeDamage = 1;
        unit.rangeDamage = 0;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_1;
        unit.waterSafe = true;
        unit.meleePow = 15;
        unit.bounceAccel = 1.05;
        unitList[UnknownEnum.Value_13] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_14;
        unit.name = scrStringExt("unit_name_14", "*", 8, 0);
        unit.cost = 8;
        unit.size = UnknownEnum.Value_64;
        unit.sprite_index = s33_Dragon;
        unit.iconSprite = s33_DragonIcon;
        unit.projSprite = s33_Flame;
        unit.hpMax = 8;
        unit.meleeDamage = 2;
        unit.meleePow = 9;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_1;
        unit.shotSequence[2] = UnknownEnum.Value_2;
        unit.rangeDamage = 3;
        unit.rangePow = 21;
        unit.projType = UnknownEnum.Value_1;
        unit.projCost = 1;
        unit.mass = 2;
        unitList[UnknownEnum.Value_14] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_15;
        unit.name = scrStringExt("unit_name_15", "*", 8, 0);
        unit.cost = 6;
        unit.size = UnknownEnum.Value_32;
        unit.sprite_index = s33_Champion;
        unit.iconSprite = s33_ChampionIcon;
        unit.hpMax = 8;
        unit.meleeDamage = 2;
        unit.rangeDamage = 0;
        unit.meleePow = 15;
        unit.rangePow = 15;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_1;
        unit.projCost = 0;
        unitList[UnknownEnum.Value_15] = unit.id;
    }
    
    unit = instance_create(-100, -100, o33_UnitClass);
    
    if (instance_exists(unit))
    {
        unit.type = UnknownEnum.Value_16;
        unit.name = scrStringExt("unit_name_16", "*", 8, 0);
        unit.cost = 6;
        unit.size = UnknownEnum.Value_32;
        unit.sprite_index = s33_Queen;
        unit.iconSprite = s33_QueenIcon;
        unit.hpMax = 12;
        unit.meleeDamage = 2;
        unit.rangeDamage = 0;
        unit.meleePow = 18;
        unit.rangePow = 18;
        unit.shotSequence[0] = UnknownEnum.Value_1;
        unit.shotSequence[1] = UnknownEnum.Value_1;
        unit.projCost = 0;
        unitList[UnknownEnum.Value_16] = unit.id;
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
    Value_16,
    Value_32 = 32,
    Value_64 = 64
}
