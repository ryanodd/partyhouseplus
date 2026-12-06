function scrJTopDown_AimAt(arg0, arg1, arg2, arg3)
{
    if (!instance_exists(arg0))
        return false;
    
    var dir;
    
    if ((arg1 - arg0.x) == 0)
    {
        if (arg2 < arg0.y)
            dir = 90;
        else
            dir = 270;
    }
    else if (arg0.x <= arg1)
    {
        dir = darctan((arg0.y - arg2) / (arg1 - arg0.x));
        
        if (dir < 0)
            dir = 360 + dir;
    }
    else
    {
        dir = darctan((arg0.y - arg2) / (arg1 - arg0.x));
        dir = 180 + dir;
    }
    
    if (arg3 == 0)
    {
        dir = round(dir / 45) + 1;
    }
    else if (arg3 == 1)
    {
        dir = round(dir / 90) + 1;
        dir = (dir * 2) - 1;
    }
    else if (arg3 == 2)
    {
        dir = round(dir / 22.5) + 1;
        dir = (dir / 2) + 0.5;
    }
    
    if (dir >= 9)
        dir = dir - 8;
    
    return dir;
}
