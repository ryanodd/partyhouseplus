function scr09_DropItem(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
{
    if (arg0 == 0)
    {
        obj = instance_create(arg4, arg5, o09_iTrashCan);
    }
    else if (arg0 == 1)
    {
        if (arg1 == 1)
            obj = instance_create(arg4, arg5, o09_iMolotov);
        else if (arg1 == 2)
            obj = instance_create(arg4, arg5, o09_iLeg);
        else if (arg1 == 3)
            obj = instance_create(arg4, arg5, o09_iHead);
        else if (arg1 == 4)
            obj = instance_create(arg4, arg5, o09_iKnife);
        else if (arg1 == 5)
            obj = instance_create(arg4, arg5, o09_iPlank);
        else if (arg1 == 6)
            obj = instance_create(arg4, arg5, o09_iDogChain);
        else if (arg1 == 7)
            obj = instance_create(arg4, arg5, o09_iChainsaw);
        else if (arg1 == 8)
            obj = instance_create(arg4, arg5, o09_iShotgun);
        else
            obj = instance_create(arg4, arg5, o09_iPipe);
    }
    else
    {
        obj = instance_create(arg4, arg5, o09_iTrashCan);
    }
    
    obj.thrower = arg2;
    
    with (obj.thrower)
    {
        if (player == 0)
            o09__Game.p1_item = -1;
        else
            o09__Game.p2_item = -1;
    }
    
    if (arg3 > 0)
        obj.hp = arg3;
    
    obj.z = arg6;
    obj.hspeed = arg7;
    obj.vspeed = arg8;
    obj.zVel = arg9;
    obj.grav = arg10;
    obj.spinning = true;
}
