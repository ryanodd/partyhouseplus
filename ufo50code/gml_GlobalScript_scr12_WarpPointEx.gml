function scr12_WarpPointEx(arg0, arg1, arg2, arg3)
{
    if (warpX >= arg0 && warpX <= arg1 && warpY >= arg2 && warpY <= arg3)
        return true;
    else
        return false;
}
