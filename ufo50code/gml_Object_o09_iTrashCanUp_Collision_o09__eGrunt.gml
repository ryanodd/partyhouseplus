if (other.animState == UnknownEnum.Value_15 && other.z > 0 && other.hspeed != 0 && scr09_CheckYAxis(y, other.y) && x < (camera_get_view_x(view_get_camera(0)) + 384 + 16))
{
    scr09_HitSound(2);
    scr09_CreatePow(other.x, other.y);
    obj = instance_create(x, y, o09_iTrashCan);
    
    if (other.x < x)
    {
        obj.x += 8;
        obj.hspeed = 2;
    }
    else
    {
        obj.x -= 8;
        obj.hspeed = -2;
    }
    
    obj.zVel = 4;
    instance_destroy();
}

enum UnknownEnum
{
    Value_15 = 15
}
