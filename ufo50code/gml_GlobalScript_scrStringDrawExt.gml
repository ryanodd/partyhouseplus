function scrStringDrawExt(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var getString = scrStringExt(arg2, arg3, arg4, arg5);
    draw_text(arg0, arg1, getString);
    return true;
}
