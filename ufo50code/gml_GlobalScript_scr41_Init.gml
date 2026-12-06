function scr41_Init()
{
    global.mmLevel = 1;
    global.mmPrevLevel = 1;
    global.mmHP = 3;
    global.mmHPgain = 0;
    global.mmHPmax = 3;
    global.mmHPtimer = 0;
    global.mmThrowPower = 0;
    global.mmStars = 0;
    global.mmStarsToGain = 0;
    global.mmStarsTimer = 0;
    global.mmFaceDirection = 1;
    global.mmObj = instance_create(0, 0, o41_StructHeldObject);
    
    with (global.mmObj)
        persistent = true;
    
    global.mmStoreObj[0] = instance_create(0, 0, o41_StructHeldObject);
    
    with (global.mmStoreObj[0])
        persistent = true;
    
    global.mmStoreObj[1] = instance_create(0, 0, o41_StructHeldObject);
    
    with (global.mmStoreObj[1])
        persistent = true;
    
    global.mmObjUnder = instance_create(0, 0, o41_StructHeldObject);
    
    with (global.mmObjUnder)
        persistent = true;
    
    for (var i = 0; i < 50; i++)
        global.mmUpgrades[i] = false;
    
    global.mmNPC = -4;
    global.mmBoss = instance_create(0, 0, o41_StructBoss);
}
