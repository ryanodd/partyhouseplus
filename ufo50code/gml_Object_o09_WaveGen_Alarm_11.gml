if (val == 1)
{
    instance_create(x + 16, y - 16 - 48, o09_iPlank);
    instance_create(x - 16, y - 16 - 32, o09_iFood);
    instance_create(x + 32, y - 32, o09_iTrashCan);
}
else if (val == 2)
{
    instance_create(x + 16, y - 16 - 48, o09__npcDog);
    instance_create(x - 16, y - 16 - 32, o09_eCorpseMale);
    instance_create(x + 32, y - 32, o09_iPipe);
}
else if (val == 3)
{
    instance_create(x - 16, y - 16 - 32, o09_eSnailAppear);
}
else if (val == 4)
{
    obj = instance_create(x + 16, y - 16 - 48, o09_eFishman);
    
    with (obj)
    {
        scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
        speed = 0;
        chargeCount = chargeCountMax;
        moveCount = 30;
        state = 302;
    }
    
    obj = instance_create(x + 32, y - 16 - 32, o09_eFishman);
    
    with (obj)
    {
        scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
        speed = 0;
        chargeCount = chargeCountMax;
        moveCount = 30;
        state = 302;
    }
}
else
{
    obj = instance_create(x + 16, y - 16 - 48, o09_eFishman);
    
    with (obj)
    {
        scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
        speed = 0;
        chargeCount = chargeCountMax;
        moveCount = 30;
        state = 302;
    }
    
    obj = instance_create(x - 16, y - 16 - 32, o09_eFishman);
    
    with (obj)
    {
        scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
        speed = 0;
        chargeCount = chargeCountMax;
        moveCount = 30;
        state = 302;
    }
    
    obj = instance_create(x + 32, y - 16 - 32, o09_eFishman);
    
    with (obj)
    {
        scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
        speed = 0;
        chargeCount = chargeCountMax;
        moveCount = 30;
        state = 302;
    }
}

instance_destroy();

enum UnknownEnum
{
    Value_9 = 9
}
