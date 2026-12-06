state = 0;
t = 0;
step = 0;
eId = 0;
weaponIdp = 0;
dflash = 0;
shotKilled = false;
soulDestroy = true;
deathType = 0;
life = 6;
scoreValue = 10;
itemValue = 0;
itemChance = 0;
specialBonusItem = 0;
invincible = 0;
dangerous = true;
STATE_INACTIVE = 0;
STATE_ACTIVE = 1;
STATE_FROZEN = 2;
STATE_FROZEN_ACTIVE = 3;
activeState = STATE_INACTIVE;
face = 1;
xx = x;
yy = y;
xsp = 0;
ysp = 0;
image_speed = 0;
depth = -10;
inactiveDepth = 80;
activeDepth = 0;
visible = false;

switch (object_index)
{
    case o24_eCloud:
        eId = UnknownEnum.Value_0;
        life = 42;
        itemValue = 3;
        itemChance = 100;
        break;
    
    case o24_eFlameshot:
        eId = UnknownEnum.Value_1;
        life = 1;
        itemValue = 0;
        itemChance = 0;
        scoreValue = 1;
        break;
    
    case o24_eFool:
        eId = UnknownEnum.Value_2;
        life = 6;
        itemValue = 0;
        
        if (scrIRandomRange(0, 9) == 0)
            itemValue = 1;
        
        itemChance = 20;
        break;
    
    case o24_ePlant:
        eId = UnknownEnum.Value_3;
        life = 42;
        itemValue = 1;
        itemChance = 100;
        break;
    
    case o24_eSiner:
        eId = UnknownEnum.Value_4;
        life = 6;
        itemValue = 0;
        itemChance = 0;
        break;
    
    case o24_eTroll:
        eId = UnknownEnum.Value_5;
        life = 80;
        itemValue = 3;
        itemChance = 100;
        break;
    
    case o24_eMonkey:
        eId = UnknownEnum.Value_6;
        life = 6;
        
        if (scrIRandomRange(0, 9) == 0)
            itemValue = 1;
        
        itemChance = 20;
        break;
    
    case o24_eSpewer:
        eId = UnknownEnum.Value_7;
        life = 20;
        itemValue = 0;
        itemChance = 0;
        break;
    
    case o24_eNest:
        eId = UnknownEnum.Value_8;
        life = 24;
        itemValue = 1;
        itemChance = 33;
        break;
    
    case o24_eBug:
        eId = UnknownEnum.Value_9;
        life = 1;
        itemValue = 0;
        itemChance = 0;
        scoreValue = 1;
        break;
    
    case o24_eBorkus:
        eId = UnknownEnum.Value_10;
        life = 150;
        itemValue = 0;
        itemChance = 0;
        break;
    
    case o24_BigBomb:
        eId = UnknownEnum.Value_11;
        life = 20;
        itemValue = 0;
        itemChance = 0;
        scoreValue = 1;
        break;
    
    case o24_eFrogBig:
        eId = UnknownEnum.Value_12;
        life = 10;
        itemValue = 0;
        
        if (scrIRandomRange(0, 9) == 0)
            itemValue = 1;
        
        itemChance = 20;
        break;
    
    case o24_eBrute:
        eId = UnknownEnum.Value_13;
        life = 80;
        itemValue = 3;
        itemChance = 100;
        break;
    
    case o24_eTriyeTorso:
        eId = UnknownEnum.Value_14;
        life = 999;
        itemValue = 0;
        itemChance = 0;
        break;
    
    case o24_eTriyeHead:
        eId = UnknownEnum.Value_15;
        life = 60;
        itemValue = 2;
        itemChance = 100;
        break;
    
    case o24_eBounce:
        eId = UnknownEnum.Value_16;
        life = 24;
        itemValue = 1;
        itemChance = 50;
        break;
    
    case o24_eBat:
        eId = UnknownEnum.Value_17;
        life = 6;
        itemValue = 0;
        
        if (scrIRandomRange(0, 9) == 0)
            itemValue = 1;
        
        itemChance = 20;
        break;
    
    case o24_eWinger:
        eId = UnknownEnum.Value_18;
        life = 180;
        itemValue = 0;
        itemChance = 0;
        break;
    
    case o24_eSlasher:
        eId = UnknownEnum.Value_19;
        life = 220;
        itemValue = 0;
        itemChance = 0;
        break;
    
    case o24_eFish:
        eId = UnknownEnum.Value_20;
        life = 1;
        itemValue = 1;
        itemChance = 50;
        break;
    
    case o24_eTossa:
        eId = UnknownEnum.Value_21;
        life = 1;
        itemValue = 1;
        itemChance = 30;
        break;
    
    case o24_ePatroid:
        eId = UnknownEnum.Value_22;
        life = 99;
        itemValue = 1;
        itemChance = 0;
    
    case o24_eSnip:
        eId = UnknownEnum.Value_23;
        life = 42;
        itemValue = 1;
        itemChance = 100;
        break;
    
    case o24_eSpirit:
        eId = UnknownEnum.Value_24;
        life = 32;
        itemValue = 1;
        itemChance = 25;
        break;
    
    case o24_eGoruk:
        eId = UnknownEnum.Value_25;
        life = 150;
        itemValue = 3;
        itemChance = 100;
        break;
    
    case o24_eKarda:
        eId = UnknownEnum.Value_26;
        life = 6;
        itemValue = 0;
        
        if (scrIRandomRange(0, 9) == 0)
            itemValue = 1;
        
        itemChance = 20;
        break;
    
    case o24_eDripper:
        eId = UnknownEnum.Value_27;
        life = 20;
        itemValue = 1;
        itemChance = 25;
        break;
    
    case o24_eLord:
        eId = UnknownEnum.Value_28;
        life = 300;
        itemValue = 0;
        itemChance = 0;
        break;
    
    case o24_eLordDrone:
        eId = UnknownEnum.Value_29;
        life = 1;
        itemValue = 0;
        itemChance = 0;
        break;
    
    case o24_eLordSpawn:
        eId = UnknownEnum.Value_30;
        life = 1;
        itemValue = 0;
        itemChance = 0;
        scoreValue = 1;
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
    Value_16,
    Value_17,
    Value_18,
    Value_19,
    Value_20,
    Value_21,
    Value_22,
    Value_23,
    Value_24,
    Value_25,
    Value_26,
    Value_27,
    Value_28,
    Value_29,
    Value_30
}
