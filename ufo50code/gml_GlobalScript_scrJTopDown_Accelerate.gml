function scrJTopDown_Accelerate(arg0, arg1, arg2, arg3, arg4)
{
    if (!instance_exists(arg0))
        return false;
    
    if (arg1 == 0)
    {
        arg0.deltaX = 0;
        arg0.deltaY = 0;
        return false;
    }
    
    arg1 = (arg1 - 1) * 45;
    var xAccel = arg2 * dcos(arg1);
    var yAccel = -arg2 * dsin(arg1);
    
    if (arg3)
    {
        arg0.deltaX = xAccel;
        arg0.deltaY = yAccel;
    }
    else
    {
        arg0.deltaX += xAccel;
        arg0.deltaY += yAccel;
    }
    
    if (arg4 > 0)
    {
        var hypo = point_distance(0, 0, arg0.deltaX, arg0.deltaY);
        
        if (hypo > 0 && hypo > arg4)
        {
            if (sign(xAccel) == sign(arg0.deltaX))
                arg0.deltaX *= arg4 / hypo;
            
            if (sign(yAccel) == sign(arg0.deltaY))
                arg0.deltaY *= arg4 / hypo;
        }
    }
    
    return true;
}
