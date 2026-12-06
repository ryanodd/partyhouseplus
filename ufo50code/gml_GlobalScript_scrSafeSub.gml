function scrSafeSub(arg0, arg1)
{
    arg0 -= arg1;
    
    if (arg0 < 0)
        return 0;
    else
        return arg0;
}
