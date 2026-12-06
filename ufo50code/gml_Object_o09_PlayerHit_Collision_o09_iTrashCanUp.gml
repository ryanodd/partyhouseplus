if (!scr09_CheckYAxis(x, other.x) || other.x >= (camera_get_view_x(view_get_camera(0)) + 384 + 16))
    exit;

if (ownerID.sprite_index == s09_pCat && (ownerID.animState == UnknownEnum.Value_8 || ownerID.animState == UnknownEnum.Value_20))
{
    with (ownerID)
        jumpAgainCount = jumpAgainCountMax;
}

if (other.subtype == 0)
{
    scr09_HitSound(2);
    scr09_CreatePow(other.x, other.y - 16);
    
    for (i = 0; i < 3; i++)
        instance_create(other.x + randSpace(16), other.y + randSpace(16), o09_fxTrash);
    
    obj = instance_create(other.x, other.y, o09_iTrashCan);
    
    if (instance_exists(ownerID))
    {
        if (ownerID.faceLeft)
        {
            obj.x -= 8;
            obj.hspeed = -2 * force;
        }
        else
        {
            obj.x += 8;
            obj.hspeed = 2 * force;
        }
        
        obj.thrower = ownerID;
    }
    
    obj.zVel = 4;
    
    with (other)
        instance_destroy();
}
else
{
    scr09_HitSound(3);
    scr09_CreatePow(other.x, other.y - 16);
    
    with (other)
        event_user(0);
}

enum UnknownEnum
{
    Value_8 = 8,
    Value_20 = 20
}
