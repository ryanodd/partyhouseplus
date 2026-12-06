function scr31_Ease(arg0, arg1, arg2, arg3)
{
    arg0 /= (arg3 / 2);
    
    if (arg0 < 1)
        return ((arg2 / 2) * arg0 * arg0) + arg1;
    
    arg0--;
    return ((-arg2 / 2) * ((arg0 * (arg0 - 2)) - 1)) + arg1;
}
