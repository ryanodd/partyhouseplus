function scrVertNav(arg0, arg1)
{
    if (pressUp)
        arg0--;
    
    if (pressDown)
        arg0++;
    
    if (arg0 > arg1)
        arg0 = 0;
    else if (arg0 < 0)
        arg0 = arg1;
    
    return arg0;
}
