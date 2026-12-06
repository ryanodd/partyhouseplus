function scr33_GetAimX(arg0, arg1)
{
    return arg0.pX + (dcos(arg1) * arg0.radius * 2);
}
