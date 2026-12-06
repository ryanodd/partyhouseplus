function scrWrap(arg0, arg1)
{
    if (arg1 == 0)
        return 0;
    
    while (arg0 < 0)
        arg0 += arg1;
    
    arg0 %= arg1;
    return arg0;
}
