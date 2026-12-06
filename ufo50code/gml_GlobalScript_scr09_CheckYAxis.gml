function scr09_CheckYAxis(arg0, arg1)
{
    if (abs(arg0 - arg1) < 16)
        return true;
    else
        return false;
}
