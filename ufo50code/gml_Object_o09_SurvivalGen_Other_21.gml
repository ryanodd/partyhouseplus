if (!instance_exists(o09__Game))
    exit;

while (numMonstersToGen > 0)
{
    var yCenter = 368;
    tx = 3872;
    ty = yCenter + 32;
    
    if (numMonstersToGen == 8)
    {
        tx = 3424;
        ty = yCenter;
    }
    else if (numMonstersToGen == 7)
    {
        tx = 3856;
        ty = yCenter;
    }
    else if (numMonstersToGen == 6)
    {
        tx = 3408;
        ty = yCenter - 16;
    }
    else if (numMonstersToGen == 5)
    {
        tx = 3872;
        ty = yCenter - 16;
    }
    else if (numMonstersToGen == 4)
    {
        tx = 3416;
        ty = yCenter + 16;
    }
    else if (numMonstersToGen == 3)
    {
        tx = 3864;
        ty = yCenter + 16;
    }
    else if (numMonstersToGen == 2)
    {
        tx = 3408;
        ty = yCenter + 32;
    }
    else if (numMonstersToGen == 1)
    {
        tx = 3872;
        ty = yCenter + 32;
    }
    
    if (o09__Game.wave > 45)
        n = rand(2, 12);
    else if (o09__Game.wave > 40)
        n = rand(1, 12);
    else if (o09__Game.wave > 35)
        n = rand(1, 11);
    else if (o09__Game.wave > 30)
        n = rand(1, 10);
    else if (o09__Game.wave > 25)
        n = rand(1, 9);
    else if (o09__Game.wave > 20)
        n = rand(1, 8);
    else if (o09__Game.wave > 15)
        n = rand(1, 7);
    else if (o09__Game.wave > 10)
        n = rand(1, 6);
    else if (o09__Game.wave > 5)
        n = rand(1, 5);
    else
        n = rand(1, 4);
    
    if (n == 6 || n > 7)
    {
        if (numBigMonsters >= numBigMonstersMax)
        {
            if (o09__Game.wave > 45)
                n = rand(2, 6);
            else if (o09__Game.wave > 45)
                n = rand(1, 6);
            
            if (n == 6)
                n = 7;
        }
    }
    
    obj = -4;
    
    if (n == 12)
    {
        obj = instance_create(tx, ty, o09_eMega);
        numBigMonsters += 1;
    }
    else if (n == 11)
    {
        obj = instance_create(tx, ty, o09_eOgre);
        numBigMonsters += 1;
    }
    else if (n == 10)
    {
        obj = instance_create(tx, ty, o09_eAlienHuge);
        numBigMonsters += 1;
    }
    else if (n == 9)
    {
        obj = instance_create(tx, ty, o09_eSkull);
        numBigMonsters += 1;
    }
    else if (n == 8)
    {
        instance_create(rand(3568, 3728), ty, o09_eSnailDrop);
        numBigMonsters += 1;
    }
    else if (n == 7)
    {
        obj = instance_create(rand(3568, 3728), ty, o09_eClown);
        
        with (obj)
        {
            speed = 0;
            z = 224;
            zVel = -6;
            state = 301;
            scr09_SetAnim(UnknownEnum.Value_17, 30, 33, 10);
        }
    }
    else if (n == 6)
    {
        obj = instance_create(tx, ty, o09_eCool);
        numBigMonsters += 1;
    }
    else if (n == 5)
    {
        obj = instance_create(tx, ty, o09_eKarate);
    }
    else if (n == 4)
    {
        obj = instance_create(tx, ty, o09_eFishman);
    }
    else if (n == 3)
    {
        obj = instance_create(tx, ty, o09_eKnifer);
    }
    else if (n == 2)
    {
        obj = instance_create(tx, ty, o09_eBomber);
    }
    else
    {
        obj = instance_create(tx, ty, o09__eGrunt);
    }
    
    if (instance_exists(obj) && n != 7 && n != 8)
        obj.state = -2;
    
    numMonstersToGen -= 1;
}

enum UnknownEnum
{
    Value_17 = 17
}
