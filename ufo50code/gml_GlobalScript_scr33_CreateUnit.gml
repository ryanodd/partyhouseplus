function scr33_CreateUnit(arg0, arg1, arg2, arg3)
{
    var unitSource = unitList[arg0];
    var newUnit = instance_create(0, 0, o33__Unit);
    
    if (instance_exists(unitSource) && instance_exists(newUnit))
    {
        newUnit.sprite_index = unitSource.sprite_index;
        newUnit.image_index = arg1 - 1;
        newUnit.iconSprite = unitSource.iconSprite;
        newUnit.projSprite = unitSource.projSprite;
        newUnit.hpMax = unitSource.hpMax;
        newUnit.meleePow = unitSource.meleePow;
        newUnit.rangePow = unitSource.rangePow;
        newUnit.waterSafe = unitSource.waterSafe;
        newUnit.sandSafe = unitSource.sandSafe;
        newUnit.meleeDamage = unitSource.meleeDamage;
        newUnit.rangeDamage = unitSource.rangeDamage;
        newUnit.shotSequence = unitSource.shotSequence;
        newUnit.projType = unitSource.projType;
        newUnit.projCost = unitSource.projCost;
        newUnit.hazType = unitSource.hazType;
        newUnit.mass = unitSource.mass;
        newUnit.bolster = unitSource.bolster;
        newUnit.poisonous = unitSource.poisonous;
        newUnit.stunner = unitSource.stunner;
        newUnit.lifeDrain = unitSource.lifeDrain;
        newUnit.immobile = unitSource.immobile;
        newUnit.mining = unitSource.mining;
        newUnit.pinballAccel = unitSource.pinballAccel;
        newUnit.bounceAccel = unitSource.bounceAccel;
        newUnit.player = arg1;
        newUnit.hp = newUnit.hpMax;
        newUnit.damage = newUnit.meleeDamage;
        
        with (newUnit)
            radius = scr33_CalcRadius();
        
        newUnit.pX = arg2;
        newUnit.x = round(newUnit.pX) - newUnit.radius;
        newUnit.pY = arg3;
        newUnit.y = round(newUnit.pY) - newUnit.radius;
        newUnit.type = arg0;
        newUnit.cost = unitSource.cost;
        newUnit.name = unitSource.name;
        newUnit.size = unitSource.size;
        
        if (newUnit.size == UnknownEnum.Value_32)
            newUnit.MAX_HEALTH = 10;
        else if (newUnit.size == UnknownEnum.Value_16)
            newUnit.MAX_HEALTH = 8;
        else if (newUnit.size == UnknownEnum.Value_64)
            newUnit.MAX_HEALTH = 12;
    }
    
    return newUnit;
}

enum UnknownEnum
{
    Value_16 = 16,
    Value_32 = 32,
    Value_64 = 64
}
