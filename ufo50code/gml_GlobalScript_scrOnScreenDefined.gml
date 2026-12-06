function scrOnScreenDefined(arg0, arg1, arg2)
{
    if (x <= (arg0 - arg2))
        return false;
    
    if (x >= (arg0 + 384 + arg2))
        return false;
    
    if (y <= (arg1 - arg2))
        return false;
    
    if (y >= (arg1 + 216 + arg2))
        return false;
    
    return true;
}
