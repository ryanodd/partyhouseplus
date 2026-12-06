function scrStringDrawCenterAltExt(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var getString = scrStringExt(arg2, arg3, arg4, arg5);
    draw_text_centered(arg0, arg1, getString, 8);
    return true;
}
