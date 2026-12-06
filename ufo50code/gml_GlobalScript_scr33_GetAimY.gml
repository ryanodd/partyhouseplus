function scr33_GetAimY(arg0, arg1)
{
    return arg0.pY - (dsin(arg1) * arg0.radius * 2);
}
