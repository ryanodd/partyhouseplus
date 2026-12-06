function scr09_PlayerHit(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
{
    if (arg0 == 0)
        obj = instance_create(arg1, arg2, o09_PlayerHit);
    else
        obj = instance_create(arg1, arg2, o09_PlayerHitLong);
    
    if (arg4 == true)
    {
        obj.faceLeft = faceLeft;
        
        if (faceLeft)
        {
            obj.xoff = arg3 * -1;
            obj.x = arg1 - arg3;
        }
        else
        {
            obj.xoff = arg3;
            obj.x = arg1 + arg3;
        }
    }
    else
    {
        obj.faceLeft = !faceLeft;
        
        if (!faceLeft)
        {
            obj.xoff = arg3 * -1;
            obj.x = arg1 - arg3;
        }
        else
        {
            obj.xoff = arg3;
            obj.x = arg1 + arg3;
        }
    }
    
    obj.damage = arg5;
    obj.force = arg6;
    obj.inAir = arg7;
    obj.ownerID = id;
}
