function scr41_ObjectCopy(arg0, arg1)
{
    if (!instance_exists(arg0) || !instance_exists(arg1))
        exit;
    
    var HELD = 0;
    var THROWN = 1;
    var REAL = 2;
    var fromType;
    
    if (arg0.object_index == o41_StructHeldObject)
        fromType = HELD;
    else if (arg0.object_index == o41__Thrown)
        fromType = THROWN;
    else
        fromType = REAL;
    
    var toType;
    
    if (arg1.object_index == o41_StructHeldObject)
        toType = HELD;
    else if (arg1.object_index == o41__Thrown)
        toType = THROWN;
    else
        toType = REAL;
    
    var from = arg0;
    var to = arg1;
    
    if (!instance_exists(from) || !instance_exists(to))
        exit;
    
    to.hp = from.hp;
    to.poisoned = from.poisoned;
    to.immune = from.immune;
    to.acidImmune = from.acidImmune;
    to.underControl = from.underControl;
    to.seed = from.seed;
    to.category = from.category;
    to.explosive = from.explosive;
    to.nuclear = from.nuclear;
    to.nuclearImmune = from.nuclearImmune;
    to.spawnObj = from.spawnObj;
    to.spawnShiftX = from.spawnShiftX;
    to.spawnShiftY = from.spawnShiftY;
    to.spawnImage = from.spawnImage;
    to.spawnCount = from.spawnCount;
    to.spawnScript = from.spawnScript;
    to.spawnVar = from.spawnVar;
    to.timer = from.timer;
    to.fragile = from.fragile;
    to.roll = from.roll;
    to.straightThrow = from.straightThrow;
    to.heavy = from.heavy;
    to.willReturn = from.willReturn;
    to.flying = from.flying;
    to.singleThrow = from.singleThrow;
    to.climber = from.climber;
    to.wallGrabber = from.wallGrabber;
    to.noShards = from.noShards;
    to.willExplode = from.willExplode;
    to.struggle = from.struggle;
    to.parachute = from.parachute;
    to.vulnerable = from.vulnerable;
    to.image = from.image;
    to.melee = from.melee;
    to.isMicro = from.isMicro;
    to.stayDead = from.stayDead;
    
    if (toType != REAL)
    {
        to.carrySprite = from.carrySprite;
        to.addHeight = from.addHeight;
        to.sprite = from.sprite;
        to.throwDamage = from.throwDamage;
        to.type = from.type;
        to.shiftX = from.shiftX;
        to.shiftY = from.shiftY;
        to.asymmetrical = from.asymmetrical;
        to.carryHeight = from.carryHeight;
        to.iconLeft = from.iconLeft;
        to.iconTop = from.iconTop;
    }
    
    if (fromType != HELD && toType == HELD)
        to.on = true;
    
    if (fromType == HELD && toType == HELD)
        to.on = from.on;
    
    if (toType == THROWN)
    {
        to.sprite_index = to.sprite;
        to.image_index = to.image;
        to.ADDITIONAL_HEIGHT = to.addHeight;
    }
    
    if (toType == REAL)
        to.image_index = to.image;
    
    if (fromType == REAL && toType == THROWN)
    {
        if (from.asymmetrical)
            to.faceDirection = from.faceDirection;
        else
            to.faceDirection = RIGHT;
        
        to.deltaX = from.deltaX;
        to.deltaY = from.deltaY;
        to.jumpDownTimer = from.jumpDownTimer;
    }
    
    if (fromType == THROWN && toType == REAL)
    {
        if (from.asymmetrical)
            to.faceDirection = from.faceDirection;
        else
            to.faceDirection = RIGHT;
        
        to.deltaX = from.deltaX;
        to.deltaY = from.deltaY;
        to.jumpDownTimer = from.jumpDownTimer;
    }
}
