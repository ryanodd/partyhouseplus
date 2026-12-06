function scrJPlat_Accelerate(arg0, arg1, arg2, arg3, arg4)
{
    if (!instance_exists(arg0))
        return false;
    
    if (arg3 != -1)
        arg3 = 1;
    
    if (arg4 == 0)
    {
        arg0.deltaX = arg1 * arg3;
        arg0.deltaY = arg2;
    }
    else
    {
        arg0.deltaX += arg1 * arg3;
        arg0.deltaY += arg2;
    }
    
    return true;
}
