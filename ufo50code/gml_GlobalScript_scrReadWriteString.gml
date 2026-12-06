function scrReadWriteString(arg0, arg1, arg2, arg3, arg4)
{
    var _section = arg0;
    
    if (arg4)
    {
        scrWriteString(arg1, arg2);
        return "";
    }
    else
    {
        return scrReadString(arg1, arg3);
    }
}
