if (x < (camera_get_view_x(view_get_camera(0)) + 384 + 16))
{
    scr09_HitSound(2);
    scr09_CreatePow(other.x, other.y);
    obj = instance_create(x, y, o09_iTrashCan);
    
    if (other.x < x)
    {
        obj.x += 8;
        obj.hspeed = 6;
    }
    else
    {
        obj.x -= 8;
        obj.hspeed = -6;
    }
    
    obj.zVel = 4;
    instance_destroy();
}
