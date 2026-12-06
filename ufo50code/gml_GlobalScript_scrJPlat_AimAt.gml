function scrJPlat_AimAt(arg0, arg1, arg2, arg3, arg4)
{
    if (!instance_exists(arg0))
        return false;
    
    var ang = point_direction(arg0.x, arg0.y, arg2, arg3);
    
    if (arg4 == 0)
    {
        arg0.deltaX = arg1 * dcos(ang);
        arg0.deltaY = -arg1 * dsin(ang);
    }
    else
    {
        arg0.deltaX += arg1 * dcos(ang);
        arg0.deltaY += -arg1 * dsin(ang);
    }
    
    return true;
}
