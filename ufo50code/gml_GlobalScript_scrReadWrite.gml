function scrReadWrite(arg0, arg1, arg2, arg3, arg4)
{
    var _section = arg0;
    
    if (arg4)
    {
        scrWriteReal(arg1, arg2);
        return 0;
    }
    else
    {
        return scrReadReal(arg1, arg3);
    }
}
