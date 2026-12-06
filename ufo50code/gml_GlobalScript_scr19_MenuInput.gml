function scr19_MenuInput(arg0, arg1, arg2, arg3, arg4, arg5)
{
    if (arg0)
    {
        if (arg2 > arg3)
            arg2--;
        else if (arg5)
            arg2 = arg4;
    }
    else if (arg1)
    {
        if (arg2 < arg4)
            arg2++;
        else if (arg5)
            arg2 = arg3;
    }
    
    return arg2;
}
