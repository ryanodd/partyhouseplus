function scrStringDrawCE(arg0, arg1, arg2, arg3)
{
    var getString = scrStringExt(arg2, "*", 0, arg3);
    draw_text_centered(arg0, arg1, getString, 8);
    return true;
}
