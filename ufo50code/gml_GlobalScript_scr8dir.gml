function scr8dir(arg0, arg1, arg2, arg3)
{
    if (arg0)
    {
        if (arg2)
            return 135;
        
        if (arg3)
            return 225;
        
        return 180;
    }
    
    if (arg1)
    {
        if (arg2)
            return 45;
        
        if (arg3)
            return 315;
        
        return 0;
    }
    
    if (arg2)
        return 90;
    
    if (arg3)
        return 270;
    
    return -1;
}
